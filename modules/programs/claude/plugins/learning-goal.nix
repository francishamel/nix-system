{ inputs, ... }:
{
  flake-file.inputs.learning-goal = {
    url = "github:DrCatHicks/learning-goal/main";
    flake = false;
  };

  flake.modules.homeManager.base = {
    my.claude.marketplaces.learning-goal = {
      src = inputs.learning-goal;
      plugins = [ "learning-goal" ];
    };
  };
}
