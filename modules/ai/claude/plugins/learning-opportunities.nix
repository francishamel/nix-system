{ inputs, ... }:
{
  flake-file.inputs.learning-opportunities = {
    url = "github:DrCatHicks/learning-opportunities/main";
    flake = false;
  };

  flake.modules.homeManager.base = {
    my.claude.marketplaces.learning-opportunities = {
      src = inputs.learning-opportunities;
      plugins = [
        "learning-opportunities"
        "learning-opportunities-auto"
        "orient"
      ];
    };
  };
}
