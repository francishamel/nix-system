{
  den.default.darwin = {
    nix.gc = {
      automatic = true;
      options = "--delete-older-than 30d";
    };

    launchd.daemons.nix-gc.serviceConfig = {
      StandardOutPath = "/var/log/nix-gc.log";
      StandardErrorPath = "/var/log/nix-gc.log";
    };
  };
}
