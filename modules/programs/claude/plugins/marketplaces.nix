{
  flake.modules.homeManager.base =
    { config, lib, ... }:
    let
      marketplaces = config.my.claude.marketplaces;
    in
    {
      options.my.claude.marketplaces = lib.mkOption {
        description = ''
          Claude plugin marketplaces, keyed by marketplace name. Each entry
          registers `src` under `programs.claude-code.marketplaces.<name>` and
          enables each of `plugins` as `<plugin>@<name>`, so the name is typed
          once.

          Don't name one `claude-plugins-official`: Claude reserves that name
          for GitHub sources from the `anthropics` org, and
          `programs.claude-code.marketplaces` always registers a directory
          source, so the marketplace fails to load.
        '';
        type = lib.types.attrsOf (
          lib.types.submodule {
            options = {
              src = lib.mkOption {
                type = lib.types.package;
                description = "The marketplace source, usually a flake input with `flake = false`.";
              };
              plugins = lib.mkOption {
                type = lib.types.listOf lib.types.str;
                description = "Plugin names to enable from this marketplace.";
              };
            };
          }
        );
        default = { };
      };

      config.programs.claude-code = {
        # { <name> = { src; plugins = [ <plugin> ]; }; }
        #   → { <name> = src; }
        marketplaces = lib.mapAttrs (_name: marketplace: marketplace.src) marketplaces;

        # { <name> = { src; plugins = [ <plugin> ]; }; }
        #   → { "<plugin>@<name>" = true; }
        settings.enabledPlugins = lib.concatMapAttrs (
          name: marketplace:
          lib.genAttrs' marketplace.plugins (plugin: lib.nameValuePair "${plugin}@${name}" true)
        ) marketplaces;
      };
    };
}
