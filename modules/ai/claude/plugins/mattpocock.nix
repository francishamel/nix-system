{ inputs, ... }:
{
  flake-file.inputs.mattpocock-skills = {
    url = "github:mattpocock/skills/v1.3.2";
    flake = false;
  };

  flake.modules.homeManager.base = {
    # `programs.claude-code.plugins.*` wraps the source in a directory of
    # top-level symlinks, which makes the paths in this plugin's `skills`
    # manifest resolve outside the plugin directory. Claude then drops every
    # skill. The marketplace route points at the store path directly, so the
    # paths stay inside.
    my.claude.marketplaces.mattpocock = {
      src = inputs.mattpocock-skills;
      plugins = [ "mattpocock-skills" ];
    };
  };
}
