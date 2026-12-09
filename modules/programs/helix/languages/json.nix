{ lib, ... }:
{
  flake.modules.homeManager.base =
    { pkgs, ... }:
    {
      programs.helix = {
        extraPackages = [ pkgs.biome ];
        languages.language = [
          {
            name = "json";
            auto-format = true;
            formatter = {
              command = lib.getExe pkgs.biome;
              args = [
                "format"
                "--stdin-file-path=buffer.json"
              ];
            };
          }
        ];
      };
    };
}
