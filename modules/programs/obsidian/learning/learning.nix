# A separate vault where a coding agent tutors and the learner writes.
# The notes are the learner's; nix only places the agent's instructions,
# its `/learn` skill, and the permission rule that keeps it out of Concepts/.
let
  vault = "vaults/learning";
in
{
  flake.modules.homeManager.base =
    { config, pkgs, ... }:
    let
      defaults = config.programs.obsidian.defaultSettings;
    in
    {
      programs.obsidian.vaults.${vault}.settings = {
        # Clicking an unwritten [[concept]] link creates it where it belongs.
        app = defaults.app // {
          newFileLocation = "folder";
          newFileFolderPath = "Concepts";
        };

        corePlugins = defaults.corePlugins ++ [
          {
            name = "bases";
            enable = true;
          }
          {
            name = "canvas";
            enable = true;
          }
          {
            name = "graph";
            enable = true;
          }
          {
            name = "global-search";
            enable = true;
          }
          {
            name = "outgoing-link";
            enable = true;
          }
          {
            name = "properties";
            enable = true;
          }
        ];

        communityPlugins = defaults.communityPlugins ++ [
          { pkg = pkgs.obsidianPlugins."obsidian-spaced-repetition"; }
        ];
      };

      home.file = {
        # Under .claude/ so Obsidian, which hides dot-folders, never lists it.
        "${vault}/.claude/CLAUDE.md".source = ./vault/instructions.md;
        "${vault}/.claude/settings.json".text = builtins.toJSON {
          permissions.deny = [ "Edit(/Concepts/**)" ];
        };
        "${vault}/.claude/skills/learn".source = ./vault/skills/learn;
      };
    };
}
