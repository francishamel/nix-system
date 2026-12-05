{
  flake.modules.darwin.base.home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "backup";
  };

  flake.modules.homeManager.base.xdg.enable = true;
}
