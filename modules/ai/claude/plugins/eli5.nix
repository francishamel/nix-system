{ inputs, ... }:
{
  flake-file.inputs.claude-plugins-community = {
    url = "github:anthropics/claude-plugins-community/main";
    flake = false;
  };

  flake.modules.homeManager.base = {
    programs.claude-code.plugins.eli5 = "${inputs.claude-plugins-community}/eli5";
  };
}
