{ config, ... }:
{
  den.aspects.jujutsu =
    { user }:
    {
      homeManager = {
        programs = {
          jujutsu = {
            enable = true;
            settings = {
              ui.default-command = "log";
              user = {
                name = user.fullName;
                email = config.flake.meta.user.gitEmail;
              };
            };
          };

          delta.enableJujutsuIntegration = true;

          jjui.enable = true;
        };
      };
    };
}
