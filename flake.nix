# DO-NOT-EDIT. This file was auto-generated using github:denful/flake-file.
# Use `nix run .#write-flake` to regenerate it.
{
  outputs = inputs: inputs.flake-parts.lib.mkFlake { inherit inputs; } (inputs.import-tree ./modules);

  inputs = {
    claude-plugins-community = {
      url = "github:anthropics/claude-plugins-community/main";
      flake = false;
    };
    claude-plugins-official = {
      url = "github:anthropics/claude-plugins-official/main";
      flake = false;
    };
    den.url = "github:denful/den/v0.20.0";
    flake-file.url = "github:denful/flake-file/v0.8.0";
    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };
    git-hooks = {
      url = "github:cachix/git-hooks.nix/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    humanlayer-skills = {
      url = "github:humanlayer/skills/main";
      flake = false;
    };
    import-tree.url = "github:denful/import-tree/v0.3.0";
    learning-goal = {
      url = "github:DrCatHicks/learning-goal/main";
      flake = false;
    };
    learning-opportunities = {
      url = "github:DrCatHicks/learning-opportunities/main";
      flake = false;
    };
    llm-agents.url = "github:numtide/llm-agents.nix/main";
    mattpocock-skills = {
      url = "github:mattpocock/skills/v1.3.2";
      flake = false;
    };
    navi-cheats = {
      url = "github:denisidoro/cheats/master";
      flake = false;
    };
    nix-darwin = {
      url = "github:lnl7/nix-darwin/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-index-database = {
      url = "github:nix-community/nix-index-database/main";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    nur = {
      url = "github:nix-community/NUR";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    obsidian-extensions = {
      url = "github:karaolidis/nix-obsidian-extensions";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    obsidian-skills = {
      url = "github:kepano/obsidian-skills/main";
      flake = false;
    };
    sublime-text-gleam = {
      url = "github:digitalcora/sublime-text-gleam/main";
      flake = false;
    };
    treefmt-nix = {
      url = "github:numtide/treefmt-nix/main";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    try = {
      url = "github:tobi/try-c/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    wrappers = {
      url = "github:lassulus/wrappers/main";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
}
