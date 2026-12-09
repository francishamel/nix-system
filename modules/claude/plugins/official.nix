{ inputs, ... }:
{
  flake-file.inputs.claude-plugins-official = {
    url = "github:anthropics/claude-plugins-official/main";
    flake = false;
  };

  flake.modules.homeManager.base = {
    # Not named `claude-plugins-official`; see `my.claude.marketplaces`.
    my.claude.marketplaces.official = {
      src = inputs.claude-plugins-official;
      plugins = [
        "github"
        "linear"
      ];
    };
  };
}
