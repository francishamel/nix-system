{
  flake.modules.homeManager.base =
    { pkgs, ... }:
    {
      my.claude.marketplaces.humanlayer = {
        src = pkgs.fetchFromGitHub {
          owner = "humanlayer";
          repo = "skills";
          rev = "3c2629142c5d437428269b1b722b08c0b87f574d";
          hash = "sha256-lJvu9CGAN/+dzmzck0CodRXn/p7GUkCbfyZxys4nIoU=";
        };
        plugins = [ "show-me" ];
      };

      programs.claude-code.context = # markdown
        ''
          - **ALWAYS** use the `show-me` skill to write a PR description. Add one visual that shows what changed. GitHub renders Mermaid and fenced code blocks, so use those. Never write an HTML file for a PR description.
        '';
    };
}
