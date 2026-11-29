{
  perSystem =
    { pkgs, ... }:
    {
      packages.verify-refactor = pkgs.writeShellApplication {
        name = "verify-refactor";
        runtimeInputs = [
          pkgs.git
          pkgs.nix-diff
        ];
        text = ''
          ref="''${1:-main}"

          if ! root=$(git rev-parse --show-toplevel 2>/dev/null); then
            echo "not inside a git repository" >&2
            exit 1
          fi
          cd "$root"

          # Flakes only see tracked files, so an unstaged new module evaluates as
          # absent — the refactor would look like a clean no-op while silently
          # dropping config.
          untracked=$(git ls-files --others --exclude-standard -- '*.nix')
          if [ -n "$untracked" ]; then
            echo "untracked .nix files are invisible to nix — run 'git add -N' on:" >&2
            while IFS= read -r file; do
              printf '  %s\n' "$file" >&2
            done <<<"$untracked"
            exit 1
          fi

          host=$(hostname -s)

          # A hostname that names no host is just a missing attribute to nix, so
          # it reports the attribute path and nothing about the machine's name.
          hosts=$(nix eval --raw ".#darwinConfigurations" --apply 'c: builtins.concatStringsSep " " (builtins.attrNames c)')
          case " $hosts " in
            *" $host "*) ;;
            *)
              echo "this machine is '$host', and the flake defines no host by that name" >&2
              echo "  hosts in the flake: $hosts" >&2
              echo "  fix: rename the host in hosts/flake-module.nix, or set this machine's hostname to one of them" >&2
              exit 1
              ;;
          esac

          rev=$(git rev-parse --verify "$ref")
          attr="darwinConfigurations.$host.config.system.build.toplevel.drvPath"

          # ?rev= rather than ?ref= so any commit-ish resolves, not just branches and tags.
          baseRef="git+file://$root?rev=$rev"

          base=$(nix eval --raw "$baseRef#$attr")
          tree=$(nix eval --raw ".#$attr")

          echo "baseline ($ref ''${rev:0:7}): $base"
          echo "working tree:            $tree"
          echo

          if [ "$base" = "$tree" ]; then
            echo "identical — the working tree does not change the built system"
            exit 0
          fi

          # import-tree walks modules/ lexicographically, so moving a file moves
          # its entries inside the merged package lists. buildEnv hashes that
          # order, which makes a pure rename look like a changed system even
          # though the environment holds exactly the same store paths.
          storePaths() {
            nix eval --raw "$1#darwinConfigurations.$host.config" --apply '
              config:
              let
                users = builtins.attrValues (config.home-manager.users or { });
                lists = [ config.environment.systemPackages ] ++ builtins.map (u: u.home.packages) users;
                paths = builtins.concatMap (l: builtins.map toString l) lists;
              in
              builtins.concatStringsSep "\n" (builtins.sort builtins.lessThan paths)
            '
          }

          # Homebrew apps live outside the store, so the package sets above
          # never see them. nix-darwin renders every homebrew.* option into one
          # Brewfile, and diffing its entry lines covers casks, brews, taps and
          # Mac App Store apps without naming each kind.
          brewEntries() {
            nix eval --raw "$1#darwinConfigurations.$host.config.homebrew.brewfile" \
              | sed -e '/^#/d' -e '/^[[:space:]]*$/d'
          }

          # Assign before comparing. A failed eval inside <(...) runs in a
          # subshell that set -e never sees, so both sets would come back empty
          # and the comparison below would call a broken eval a match.
          basePkgs=$(storePaths "$baseRef" | LC_ALL=C sort -u)
          treePkgs=$(storePaths "." | LC_ALL=C sort -u)
          baseBrew=$(brewEntries "$baseRef" | LC_ALL=C sort -u)
          treeBrew=$(brewEntries "." | LC_ALL=C sort -u)

          # Prints the lines only in $1 under the label $2, and reports whether
          # it printed any.
          onlyIn() {
            local lines
            lines=$(LC_ALL=C comm -23 <(printf '%s\n' "$1") <(printf '%s\n' "$2") | sed '/^$/d')
            [ -n "$lines" ] || return 1
            while IFS= read -r line; do
              # Shorten store paths to their name; Brewfile lines print whole.
              case "$line" in /nix/store/*) line="''${line##*/}" ;; esac
              printf '  %s %s\n' "$3" "$line"
            done <<<"$lines"
          }

          same=1
          onlyIn "$basePkgs" "$treePkgs" "removed:" && same=0
          onlyIn "$treePkgs" "$basePkgs" "added:  " && same=0
          onlyIn "$baseBrew" "$treeBrew" "removed:" && same=0
          onlyIn "$treeBrew" "$baseBrew" "added:  " && same=0

          # A changed option, like trusted: false, shows above as one entry
          # removed and re-added. Only an entry whose name is gone from the
          # working tree gets uninstalled, so compare names for the warning.
          brewNames() { printf '%s\n' "$1" | cut -d, -f1 | LC_ALL=C sort -u; }
          gone=$(LC_ALL=C comm -23 <(brewNames "$baseBrew") <(brewNames "$treeBrew") | sed '/^$/d')
          if [ -n "$gone" ]; then
            cleanup=$(nix eval --raw ".#darwinConfigurations.$host.config.homebrew.onActivation.cleanup")
            if [ "$cleanup" != none ]; then
              echo
              echo "warning: homebrew cleanup is \"$cleanup\", so the next switch uninstalls:" >&2
              while IFS= read -r name; do printf '  %s\n' "$name" >&2; done <<<"$gone"
            fi
          fi

          if [ "$same" = 1 ]; then
            # Matching sets rule out an added or removed package or Homebrew
            # entry. They do not prove a reordering: any edit to config content
            # — a darwin default, a program setting, an init block — also moves
            # the drvPath while leaving the sets alone. nix-diff names the cause.
            echo "no package or Homebrew entry added or removed"
            echo "the drvPath moved for some other reason; see nix-diff below"
          else
            echo
            echo "the sets above differ, so this is not a pure reordering"
          fi
          echo

          nix-diff --line-oriented --context 2 --skip-already-compared "$base" "$tree"
        '';
      };
    };
}
