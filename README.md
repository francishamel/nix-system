# nix-system

Nix-based system configuration using flakes, nix-darwin, and home-manager. Organized using the [dendritic pattern](https://github.com/mightyiam/dendritic).

## Supported Architectures

- **aarch64-darwin** (Apple Silicon)

## Installation from Scratch

1. [Install Nix](https://nixos.org/download#nix-install-macos)
2. Clone this repo
3. In `modules/hosts/francis-atob-macbook-pro.nix`, rename the host to match the output of `hostname`, and set the user facts on `users.francis`
4. To change the username, rename the `users.francis` key there and the `den.aspects.francis` aspect in `modules/users/francis.nix`
5. Run initial build: `nix run --extra-experimental-features 'nix-command flakes' nix-darwin -- switch --flake .#`

## Adding New Hosts

The system is built with [den](https://den.denful.dev). Add a file under `modules/hosts/`, modeled on `modules/hosts/francis-atob-macbook-pro.nix`:

```nix
{
  config,
  den,
  inputs,
  ...
}:
{
  den.hosts.aarch64-darwin.new-hostname = {
    instantiate = inputs.nix-darwin.lib.darwinSystem;
    users.francis = {
      classes = [ "homeManager" ];
      githubUsername = "...";
      fullName = "...";
      gitEmail = "...";
    };
  };

  den.aspects.new-hostname = {
    includes = [
      den.batteries.hostname
      den.batteries.mutual-provider
    ];

    darwin.imports = [ config.flake.modules.darwin.base ];
  };
}
```

`config.flake.modules.darwin.base` carries every darwin module in the flake. The host aspect holds only what this host needs, plus any per-host override. The user aspect in `modules/users/francis.nix` brings the home-manager modules.

## Module Organization

All configuration lives in `modules/`, one file per subject, following the dendritic pattern. Each file exports to `flake.modules` targets (`darwin.base`, `homeManager.base`, `homeManager.darwin`), to a den aspect, or to both. Directories are navigation only. See `CLAUDE.md` for detailed architecture documentation.
