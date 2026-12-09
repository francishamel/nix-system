# CLAUDE.md

Nix-based macOS system config using flakes, nix-darwin, and home-manager. Follows the **dendritic pattern**: each `.nix` file under `modules/` is a flake-parts module exporting one feature across multiple configuration targets.

## Commands

Run `just` to see available commands.

## Key Architecture

**Every `.nix` file under `modules/`**, at any depth, is a flake-parts module that exports to one or more of:

- `flake.modules.darwin.base` — nix-darwin system config
- `flake.modules.homeManager.base` — home-manager, all platforms
- `flake.modules.homeManager.darwin` — macOS-specific
- `den.aspects.<feature>` — config that reads the user, as `{ user }: { homeManager = ...; }`. See `modules/gh.nix`

A `flake.modules` target is on as soon as the file exists. A den aspect does nothing until it is listed in `includes` in `modules/users/francis.nix`, and den gives no warning when it is missing. Run `just vr` after adding one.

`import-tree` auto-imports those files recursively. Non-`.nix` files under `modules/` (`.py`, `.ts`, `.toml`, `.json`) are assets a sibling module references, not modules.

`modules/hosts/` and `modules/users/` build the system with [den](https://den.denful.dev). They declare the host and user, import `flake.modules.darwin.base` into the host aspect, and the two `homeManager` targets into the user aspect. den calls `darwinSystem` and wires home-manager. Host, user and aspect names must be literals: deriving them from `config.flake` recurses, because den's flake outputs depend on `den.aspects`.

**`flake.nix` is generated** by [flake-file](https://flake-file.denful.dev). Never edit it. Declare inputs with `flake-file.inputs.<name>` in the module that uses them (shared ones live in `modules/flake.nix`), then run `nix run .#write-flake`. A source that isn't a flake (a plugin, a theme, a syntax definition) is an input too, with `flake = false`, not `fetchFromGitHub`. See `modules/bat.nix`. A pre-commit hook runs `write-flake` on any commit that touches `modules/**/*.nix` or `flake.nix`, and fails the commit if it rewrote `flake.nix`: stage it and commit again. `nix flake check` also fails if `flake.nix` is out of sync.

**Directories under `modules/` are navigation only.** `import-tree` assigns them no meaning — it walks the tree and merges whatever it finds. A subject earns a folder once it has several files. The rule guides new folders; the single-file folders already in the tree are fine and need no flattening.

- `modules/nix/` — nix itself: settings, garbage collection, caches, the unfree allowlist, the index
- `modules/system/` — the machine: macOS defaults, DNS, fingerprint sudo, home-manager, homebrew, state version
- `modules/dev/` — this repo: formatter, git hooks, `verify-refactor`; writes `perSystem`, touches no machine
- `modules/` — programs, one file each

**Cross-module sharing** uses two namespaces, and neither needs `specialArgs`. Both declare each option in the module that sets it.

- `flake.meta.*` — facts worth querying from outside, like the nixpkgs config. It is a flake output, so `nix eval .#meta` reports the whole contract. See `modules/nix/unfree-packages.nix`.
- `my.*` — internal plumbing, never a flake output. Use it when the value only matters inside this flake. It lives at two unrelated levels: `my.zsh.initOrder` is a top-level flake-parts option that other modules read; `my.onepassword` is a home-manager option that only `modules/onepassword.nix` uses, to keep a darwin-only path out of the shared config.

**Unfree packages**: add to `nixpkgs.allowedUnfreePackages` in the relevant module; `modules/nix/unfree-packages.nix` aggregates them.

**Global nix settings**: add to `nix.settings` in any module; `modules/nix/settings.nix` propagates them.

**zsh startup**: never write a bare `programs.zsh.initContent`. Pick a slot from `my.zsh.initOrder` and wrap the block in `lib.mkOrder`. The slots and the reason for each number live in `modules/programs/zsh.nix`.

## Gotchas

- Hostname in `modules/hosts/francis-atob-macbook-pro.nix` must match the system hostname
- User facts live on `users.francis` in `modules/hosts/francis-atob-macbook-pro.nix`. The key is the username; aspects that take `{ user }` read `user.userName`, `user.githubUsername`, `user.fullName` and `user.gitEmail`. den reserves `user.name` for the key. `modules/users/schema.nix` declares each fact and makes the user strict: a new fact needs an option there, or evaluation fails
- A user aspect that sets darwin config must go through `provides.to-hosts` (see `modules/users/francis.nix`), and the host must include `den.batteries.mutual-provider`. Without the battery, den drops that content after 2027-01-01
- Always check existing modules with `rg "programs\." modules/` before adding new ones
