{ config, lib, ... }:
let
  user = config.flake.meta.user;
in
{
  options.flake.meta.user = lib.mkOption {
    description = "The single human this configuration is built for.";
    type = lib.types.submodule {
      options = {
        username = lib.mkOption {
          type = lib.types.str;
          description = "POSIX account name. Also the home-manager user and the macOS primary user.";
        };

      };
    };
  };

  config.flake = {
    meta.user = {
      username = "francis";
    };

    modules.darwin.base.nix.settings.trusted-users = [ user.username ];
  };
}
