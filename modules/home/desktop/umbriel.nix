{ hostName, lib, ... }:

{ 
  programs.umbriel = {
    enable = true;

    settings = {
      general = {
        autostart = [ 
          "noctalia"
          "tutanota-desktop --password-store=gnome-libsecret -a"
          "/run/current-system/sw/libexec/pam_kwallet_init"
          ];
        show_cheatsheet = true;
      };

      environment = {
        QT_QPA_PLATFORMTHEME = "qt6ct";
      };

      layout = {
        mode = "scrolling";
        gap = 5;
      };

      window_rule = [{
          match.app_id = "^helium$";
          opacity = 0.85;
          blur = true;
          blur_ignore_alpha = 0.7;
        }
        {
          match.app_id = "^com.discord.libdiscord$";
          opacity = 0.8;
          blur = true;
          blur_ignore_alpha = 0.7;
          title_bar = "off";
        }
        {
          match.app_id = "^thunderbird$";
          opacity = 0.85;
          blur = true;
          blur_ignore_alpha = 0.7;
        }
        {
          match.app_id = "^steam$";
          opacity = 0.85;
          blur = true;
          blur_ignore_alpha = 0.7;
        }
        {
          match.app_id = "^codium$";
          opacity = 0.85;
          blur = true;
          blur_ignore_alpha = 0.7;
        }
        {
          match.app_id = "^Spotify$";
          opacity = 0.85;
          blur = true;
          blur_ignore_alpha = 0.7;
        }
      ];

      input.keyboard.layout = "de";
      output = lib.mkIf (hostName == "nixxer") {
        "DP-2" = {
          mode = "1920x1080@180";
          position = [ 0 1080 ];
          scale = 1.0;
        };

        "DP-3" = {
          mode = "1920x1080@74.973";
          position = [ 1920 1080 ];
          scale = 1.0;
        };

        "HDMI-A-1" = {
          mode = "1920x1080@74.973";
          position = [ 960 0 ];
          scale = 1.0;
        };
      };

      keybinds = {
        # Anwendungen
        "Mod+Return" = "spawn kitty";
        "Mod" = "spawn noctalia msg panel-toggle launcher";
        "Mod+Comma" = "spawn noctalia msg settings-toggle";
        "Mod+V" = "spawn noctalia msg panel-toggle clipboard";
        "Mod+Escape" = "spawn noctalia msg panel-toggle session";

        # Fenster
        "Mod+Q" = "window-close";
        "Mod+H" = "window-focus-left";
        "Mod+J" = "window-focus-down";
        "Mod+K" = "window-focus-up";
        "Mod+L" = "window-focus-right";

        "Mod+R" = "window-cycle-primary-extent";
        "Mod+Shift+R" = "window-cycle-primary-extent-back";
        "Mod+Minus" = "window-modify-primary-extent -0.02";
        "Mod+Plus" = "window-modify-primary-extent +0.02";
        "Mod+Ctrl+Minus" = "window-modify-secondary-extent -0.02";
        "Mod+Ctrl+Plus" = "window-modify-secondary-extent +0.02";

        # Workspaces
        "Mod+1" = "workspace-switch --index 1";
        "Mod+2" = "workspace-switch --index 2";
        "Mod+3" = "workspace-switch --index 3";
        "Mod+4" = "workspace-switch --index 4";

        "Mod+Shift+1" = "window-move-to-workspace --index 1";
        "Mod+Shift+2" = "window-move-to-workspace --index 2";
        "Mod+Shift+3" = "window-move-to-workspace --index 3";
        "Mod+Shift+4" = "window-move-to-workspace --index 4";

        # Fenster verschieben
        "Mod+Shift+H" = "column-move-left";
        "Mod+Shift+L" = "column-move-right";

        # Layout und Übersicht
        "Mod+Shift+F" = "window-toggle-fullscreen";
        "Mod+F" = "window-toggle-maximize";
        "Mod+T" = "window-toggle-floating";
        "Mod+O" = "overview-toggle";

        "Mod+E" = "spawn luciole";
        "Mod+Alt+L" = "spawn noctalia msg session lock";

        "Alt+Tab" = "spawn noctalia msg window-switcher hold";
        "Alt+Shift+Tab" = "spawn noctalia msg window-switcher hold reverse";

        # Screenshot
        "Mod+Shift+S" = "spawn noctalia msg screenshot-region";

        # Keybind-Übersicht
        "Mod+Shift+Question" = "cheatsheet-toggle";

        # Laptop Spezifisch                
        # Lautstärke
        "XF86AudioRaiseVolume" = {
          action = "spawn noctalia msg volume-up";
          allow_when_locked = true;
        };

        "XF86AudioLowerVolume" = {
          action = "spawn noctalia msg volume-down";
          allow_when_locked = true;
        };

        "XF86AudioMute" = {
          action = "spawn noctalia msg volume-mute";
          allow_when_locked = true;
          repeat = false;
        };

        # Mikrofon
        "XF86AudioMicMute" = {
          action = "spawn noctalia msg mic-mute";
          allow_when_locked = true;
          repeat = false;
        };

        "Mod+asciicircum" = {
          action = "spawn noctalia msg mic-mute";
          allow_when_locked = true;
          repeat = false;
        };

        # Bildschirmhelligkeit
        "XF86MonBrightnessUp" = {
          action = "spawn noctalia msg brightness-up";
          allow_when_locked = true;
        };

        "XF86MonBrightnessDown" = {
          action = "spawn noctalia msg brightness-down";
          allow_when_locked = true;
        };

        # Mediensteuerung
        "XF86AudioPlay" = {
          action = "spawn noctalia msg media toggle";
          repeat = false;
        };

        "XF86AudioPrev" = "spawn noctalia msg media previous";
        "XF86AudioNext" = "spawn noctalia msg media next";
      };
    };
  };
}