{ lib, ... }:
{
  flake.modules.homeManager.base =
    { pkgs, ... }:
    let
      # Biome picks the parser from the file extension, so each language gets a
      # stand-in name. Biome reads `biome.json` from the working directory.
      biomeFormatter = ext: {
        command = lib.getExe pkgs.biome;
        args = [
          "format"
          "--stdin-file-path=buffer.${ext}"
        ];
      };
    in
    {
      programs.helix = {
        extraPackages = [
          pkgs.biome
          pkgs.typescript-language-server
        ];
        languages.language = [
          {
            name = "javascript";
            auto-format = true;
            formatter = biomeFormatter "jsx";
          }
          {
            name = "typescript";
            auto-format = true;
            formatter = biomeFormatter "ts";
          }
          {
            name = "tsx";
            auto-format = true;
            formatter = biomeFormatter "tsx";
          }
        ];
      };
    };
}
