{ config, inputs, ... }:
let
  username = "francis";
  hostname = "francis-atob-macbook-pro";
  m = config.flake.modules;
in
{
  imports = [ inputs.den.flakeModule ];

  flake-file.inputs.den.url = "github:denful/den/v0.20.0";

  den.hosts.aarch64-darwin.${hostname} = {
    instantiate = inputs.nix-darwin.lib.darwinSystem;
    users.${username}.classes = [ "homeManager" ];
  };

  den.aspects.${hostname}.darwin = _: {
    imports = [ m.darwin.base ];

    networking.hostName = hostname;

    # An MDM tool force-installs 1Password.app on this machine, so nix must
    # not write over it. That app still supplies op-ssh-sign.
    programs._1password-gui.enable = false;
  };

  den.aspects.${username}.homeManager = _: {
    imports = [
      m.homeManager.base
      m.homeManager.darwin
    ];
  };
}
