{ inputs, ... }:
{
  imports = [
    inputs.git-hooks.flakeModule
  ];

  perSystem =
    { config, pkgs, ... }:
    {
      pre-commit.check.enable = false;
      pre-commit.settings.package = pkgs.prek;

      pre-commit.settings.hooks = {
        treefmt = {
          enable = true;
          packageOverrides.treefmt = config.treefmt.build.wrapper;
        };
        write-flake = {
          enable = true;
          name = "write-flake";
          entry = "nix run .#write-flake";
          files = "^(flake\\.nix|modules/.*\\.nix)$";
          pass_filenames = false;
        };
      };

      devShells.default = config.pre-commit.devShell;
    };
}
