{ lib, ... }:
{
  den.schema.user = {
    isStrict = true;

    config.classes = lib.mkDefault [ "homeManager" ];

    options = {
      fullName = lib.mkOption {
        type = lib.types.str;
        description = "Full name, as it appears in commit authorship.";
      };

      gitEmail = lib.mkOption {
        type = lib.types.str;
        description = "Author email for git and jujutsu commits, and the identity in the SSH allowed-signers file.";
      };

      githubUsername = lib.mkOption {
        type = lib.types.str;
        description = "GitHub handle, used by the gh CLI.";
      };
    };
  };
}
