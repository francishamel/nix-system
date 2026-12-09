{
  den.default.darwin.homebrew = {
    enable = true;
    enableZshIntegration = true;
    onActivation = {
      autoUpdate = false;
      cleanup = "zap";
      upgrade = false;
    };
  };
}
