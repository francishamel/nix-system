# kepano/obsidian-skills, installed into each vault rather than globally:
# obsidian-markdown would otherwise fire on every .md file in code repos.
{ inputs, ... }:
{
  flake-file.inputs.obsidian-skills = {
    url = "github:kepano/obsidian-skills/main";
    flake = false;
  };

  flake.modules.homeManager.base =
    {
      config,
      lib,
      ...
    }:
    let
      src = inputs.obsidian-skills;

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
