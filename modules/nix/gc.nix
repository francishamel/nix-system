{ lib, ... }:
let
  gc = {
    automatic = true;
    options = "--delete-older-than 30d";
  };
in
{
  flake.modules.darwin.base.nix.gc = gc;
  flake.modules.homeManager.base.nix.gc = gc;

  flake.modules.homeManager.darwin =
    { config, ... }:
    {
      launchd.agents.nix-gc.config.ProgramArguments = lib.mkForce (
        [ "${config.nix.package}/bin/nix-collect-garbage" ] ++ lib.splitString " " gc.options
      );
    };
}
