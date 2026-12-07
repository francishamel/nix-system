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
    ];

    homeManager = {
      imports = [
        config.flake.modules.homeManager.base
        config.flake.modules.homeManager.darwin
      ];
    };
  };
}
