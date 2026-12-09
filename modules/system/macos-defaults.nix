{
  den.default.darwin.system.defaults = {
    ".GlobalPreferences"."com.apple.sound.beep.sound" = "/System/Library/Sounds/Blow.aiff";
    loginwindow.GuestEnabled = false;
    dock = {
      autohide = true;
      autohide-delay = 0.1;
      autohide-time-modifier = 0.5;
      enable-spring-load-actions-on-all-items = false;
      launchanim = false;
      mru-spaces = false;
      show-process-indicators = false;
      static-only = true;

      # Disable all hot corners
      wvous-tl-corner = 1;
      wvous-tr-corner = 1;
      wvous-bl-corner = 1;
      wvous-br-corner = 1;
    };
    finder = {
      AppleShowAllExtensions = true;
      FXEnableExtensionChangeWarning = false;
      QuitMenuItem = true;
    };
    NSGlobalDomain = {
      "com.apple.swipescrolldirection" = false;
      "com.apple.trackpad.scaling" = 1.25;
    };
  };
}
