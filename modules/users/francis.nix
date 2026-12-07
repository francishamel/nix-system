{ config, den, ... }:
{
  den.aspects.francis = {
    includes = [
      den.batteries.define-user
      den.batteries.primary-user
      den.aspects.gh
      den.aspects.git
      den.aspects.jujutsu
      den.aspects.onepassword
      (den.batteries.user-shell "zsh")
    ];

    homeManager = {
      imports = [
        config.flake.modules.homeManager.base
        config.flake.modules.homeManager.darwin
      ];
    };

    provides.to-hosts =
      { user, ... }:
      {
        darwin.nix.settings.trusted-users = [ user.userName ];
      };
  };
}
