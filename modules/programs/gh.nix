{
  den.aspects.gh =
    { user }:
    {
      homeManager =
        { config, pkgs, ... }:
        {
          programs.gh = {
            enable = true;
            gitCredentialHelper.enable = false;
            extensions = [ pkgs.gh-stack ];
            settings = {
              aliases = {
                "prc" = "pr create --web --assignee @me";
                "prv" = "pr view --web";
                "rc" = "repo clone $1 ${config.home.homeDirectory}/src/gh/$1";
                "rcme" = "repo clone $1 ${config.home.homeDirectory}/src/gh/${user.githubUsername}/$1";
              };
              git_protocol = "ssh";
            };
          };
        };
    };
}
