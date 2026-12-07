{ config, ... }:
let
  gitEmail = config.flake.meta.user.gitEmail;
in
{
  den.aspects.git =
    { user }:
    {
      homeManager = {
        programs.git = {
          enable = true;
          settings = {
            alias = {
              committers = "shortlog --summary --numbered --email";
              file-authors = "shortlog --summary --numbered --email --";
              print-branch = "rev-parse --abbrev-ref HEAD";
              setup-blame = "config blame.ignoreRevsFile .git-blame-ignore-revs";
              unset-blame = "config --unset blame.ignoreRevsFile";
            };
            branch.sort = "-committerdate";
            column.ui = "auto";
            core.untrackedCache = true;
            diff = {
              algorithm = "histogram";
              colorMoved = true;
              mnemonicPrefix = true;
            };
            fetch.prune = true;
            help.autocorrect = 10;
            init.defaultBranch = "main";
            log.date = "iso";
            merge.conflictstyle = "zdiff3";
            pull.rebase = true;
            push = {
              autoSetupRemote = true;
              default = "current";
              useForceIfIncludes = true;
            };
            rebase = {
              autoStash = true;
              autosquash = true;
              updateRefs = true;
            };
            rerere.enabled = true;
            status.submoduleSummary = true;
            user = {
              email = gitEmail;
              name = user.fullName;
            };
          };
        };
      };
    };
}
