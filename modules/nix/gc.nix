let
  gc = {
    automatic = true;
    options = "--delete-older-than 30d";
  };
in
{
  flake.modules.darwin.base.nix.gc = gc;
  flake.modules.homeManager.base.nix.gc = gc;
}
