{
  config,
  den,
  inputs,
  ...
}:
{
  den.hosts.aarch64-darwin.francis-atob-macbook-pro = {
    instantiate = inputs.nix-darwin.lib.darwinSystem;
    users.francis = {
      classes = [ "homeManager" ];
      githubUsername = "francishamel";
      fullName = "Francis Hamel";
      gitEmail = "36383308+francishamel@users.noreply.github.com";
    };
  };

  den.aspects.francis-atob-macbook-pro = {
    includes = [
      den.batteries.hostname
      den.batteries.mutual-provider
    ];

    darwin = {
      imports = [ config.flake.modules.darwin.base ];

      # An MDM tool force-installs 1Password.app on this machine, so nix must
      # not write over it. That app still supplies op-ssh-sign.
      programs._1password-gui.enable = false;
    };
  };
}
