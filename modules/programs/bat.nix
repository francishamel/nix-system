{ inputs, ... }:
{
  flake-file.inputs.sublime-text-gleam = {
    url = "github:digitalcora/sublime-text-gleam/main";
    flake = false;
  };

  flake.modules.homeManager.base = {
    programs.bat = {
      enable = true;
      config.theme = "Nord";
      syntaxes.gleam = {
        src = inputs.sublime-text-gleam;
        file = "package/Gleam.sublime-syntax";
      };
    };
  };
}
