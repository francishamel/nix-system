# kepano/obsidian-skills, installed into each vault rather than globally:
# obsidian-markdown would otherwise fire on every .md file in code repos.
{
  flake.modules.homeManager.base =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      src = pkgs.fetchFromGitHub {
        owner = "kepano";
        repo = "obsidian-skills";
        rev = "3ccff5338ea700537839b21900aa5358a0402c98";
        hash = "sha256-kyH07EVmwIEC/q6i91Kz8mPE78j9ITga2NZUpU1+nHU=";
      };

      # defuddle and knap each need their own CLI; left out until wanted.
      skills = [
        "obsidian-markdown"
        "obsidian-bases"
        "json-canvas"
        "obsidian-cli"
      ];

      vaults = builtins.filter (vault: vault.enable) (
        builtins.attrValues config.programs.obsidian.vaults
      );
    in
    {
      home.file = lib.listToAttrs (
        lib.concatMap (
          vault:
          map (
            skill:
            lib.nameValuePair "${vault.target}/.claude/skills/${skill}" { source = "${src}/skills/${skill}"; }
          ) skills
        ) vaults
      );
    };
}
