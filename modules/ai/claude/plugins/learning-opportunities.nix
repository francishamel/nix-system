{
  flake.modules.homeManager.base =
    { pkgs, ... }:
    {
      my.claude.marketplaces.learning-opportunities = {
        src = pkgs.fetchFromGitHub {
          owner = "DrCatHicks";
          repo = "learning-opportunities";
          rev = "e5f985d376461993253d285096ed0f4b4a095858";
          hash = "sha256-xMpy9XxMaNCIAOr2dffrc5dyRt56jlam+XQjrNapsEw=";
        };
        plugins = [
          "learning-opportunities"
          "learning-opportunities-auto"
          "orient"
        ];
      };
    };
}
