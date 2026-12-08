{ inputs, ... }:
{
  flake-file.inputs.navi-cheats = {
    url = "github:denisidoro/cheats/master";
    flake = false;
  };

  flake.modules.homeManager.base = {
    programs.navi = {
      enable = true;
      enableZshIntegration = true;
      settings.cheats.paths = [ "${inputs.navi-cheats}" ];
    };
  };
}
