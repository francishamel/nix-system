{ inputs, ... }:
{
  flake-file.inputs.humanlayer-skills = {
    url = "github:humanlayer/skills/main";
    flake = false;
  };

  flake.modules.homeManager.base = {
    my.claude.marketplaces.humanlayer = {
      src = inputs.humanlayer-skills;
      plugins = [ "show-me" ];
    };

    programs.claude-code.context = # markdown
      ''
        - **ALWAYS** use the `show-me` skill to write a PR description. Add one visual that shows what changed. GitHub renders Mermaid and fenced code blocks, so use those. Never write an HTML file for a PR description.
      '';
  };
}
