{ config, ... }:
{
  den.aspects.francis.homeManager = {
    imports = [
      config.flake.modules.homeManager.base
      config.flake.modules.homeManager.darwin
    ];
  };
}
