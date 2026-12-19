{
  module =
    { ... }:
    let
      mkNoRepeat = action: {
        inherit action;
        repeat = false;
      };
      mkAllowLocked = action: {
        inherit action;
        allow_when_locked = true;
      };
    in
    {
      hm.programs.umbriel.settings = {
        keybinds = {
          # Disable key repeats when launching applications
          "Mod+Return" = mkNoRepeat "spawn kitty";
          "Mod+B" = mkNoRepeat "spawn zen-beta";
          "Mod+E" = mkNoRepeat "spawn luciole";

          # Session management
          "Ctrl+Alt+Delete" = "spawn noctalia msg panel-toggle session";
          "Ctrl+Alt+L" = "spawn noctalia msg session lock";

          # Notifications
          "Mod+N" = "spawn noctalia msg panel-toggle control-center notifications";
          "Mod+Shift+N" = "spawn noctalia msg notification-dnd-toggle";

          # Screenshot
          "Mod+S" = "spawn noctalia msg screenshot-region";
          "Mod+Shift+S" = "spawn noctalia msg screenshot-fullscreen";

          # Launcher
          "Mod+D" = "spawn noctalia msg panel-toggle launcher";

          # Clipboard
          "Mod+v" = "spawn noctalia msg panel-toggle clipboard";
          "Mod+Apostrophe" = "spawn noctalia msg panel-toggle wallpaper";

          # Allow volume and media controls via lockscreen
          XF86AudioLowerVolume = mkAllowLocked "spawn noctalia msg volume-down";
          XF86AudioRaiseVolume = mkAllowLocked "spawn noctalia msg volume-up";
          XF86AudioMute = mkAllowLocked "spawn noctalia msg volume-mute";
          XF86AudioPlay = mkAllowLocked "spawn playerctl play";
          XF86AudioPause = mkAllowLocked "spawn playerctl pause";
          XF86AudioNext = mkAllowLocked "spawn playerctl next";
          XF86AudioPrev = mkAllowLocked "spawn playerctl previous";
          XF86MonBrightnessDown = mkAllowLocked "spawn noctalia msg brightness-down";
          XF86MonBrightnessUp = mkAllowLocked "spawn noctalia msg brightness-up";
          XF86AudioMicMute = mkAllowLocked "spawn noctalia msg mic-mute";

          # Overview
          "Mod+O" = "overview-toggle";

          # Window focus
          "Mod+H" = "window-focus-left";
          "Mod+J" = "window-focus-or-workspace-down";
          "Mod+K" = "window-focus-or-workspace-up";
          "Mod+L" = "window-focus-right";

          # Window move
          "Mod+Ctrl+H" = "window-swap-left";
          "Mod+Ctrl+J" = "window-move-or-workspace-down";
          "Mod+Ctrl+K" = "window-move-or-workspace-up";
          "Mod+Ctrl+L" = "window-swap-right";

          # Window stacking
          "Mod+Shift+H" = "window-consume-or-expel-left";
          "Mod+Shift+L" = "window-consume-or-expel-right";

          # Window resizing
          "Mod+M" = "window-toggle-maximize";
          "Mod+F" = "window-toggle-fullscreen";
          "Mod+R" = "window-cycle-primary-extent";
          "Mod+Shift+R" = "window-cycle-primary-extent-back";
          "Mod+T" = "window-cycle-secondary-extent";
          "Mod+Shift+T" = "window-cycle-secondary-extent-back";

          # Window and workspace switching
          "Alt+Tab" = "spawn noctalia msg window-switcher hold";
          "Mod+Tab" = "workspace-focus-last";

          # Window handling
          "Mod+Q" = "window-close";
          "Mod+Shift+Q" = "window-kill";
          "Mod+P" = "window-toggle-pinned";
          "Mod+Shift+F" = "window-toggle-floating";

          # Screencast
          "Mod+0" = "screencast-clear";
          "Mod+Shift+0" = "screencast-set-window";
          "Mod+Ctrl+0" = "screencast-set-output";

          # Scratchpad
          "Mod+Space" = "scratchpad-toggle";
          "Mod+Shift+Space" = "window-move-to-scratchpad";
          "Mod+Ctrl+Space" = "window-restore-from-scratchpad";

          # Zoom
          # effects.in_capture is responsible for zooms in screencasts and screenshots
          "Mod+Ctrl+WheelUp" = "zoom-in";
          "Mod+Ctrl+WheelDown" = "zoom-out";

          # Misc
          "Ctrl+Alt+H" = "cheatsheet-toggle";
          "Mod+Alt+R" = "config-reload";
          "Mod+Escape" = "session-quit skip-confirmation";
          "Mod+Slash" = "cursor-hide";
          "Mod+Y" = "workspace-set-layout toggle";
          "Mod+Shift+Y" = "workspace-arrange master";
        };
      };
    };
}
