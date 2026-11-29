{
  flake.modules.homeManager.base =
    { pkgs, ... }:
    {
      # Not named `claude-plugins-official`; see `my.claude.marketplaces`.
      my.claude.marketplaces.official = {
        src = pkgs.fetchFromGitHub {
          owner = "anthropics";
          repo = "claude-plugins-official";
          rev = "5088261e0e51d8d20c7312641a4a772ead0628a8";
          hash = "sha256-ideJZdm5itdFsi4fW+RQT1DKX/6PGYPL5Eatsdikprk=";
        };
        plugins = [
          "github"
          "linear"
        ];
      };
    };
}
