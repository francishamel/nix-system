{ config, den, ... }:
{
  den.aspects.francis = {
    includes = [
      den.batteries.define-user
      den.batteries.primary-user
    ];

    homeManager = {
      imports = [
        config.flake.modules.homeManager.base
        config.flake.modules.homeManager.darwin
      ];
    };
  };
}
