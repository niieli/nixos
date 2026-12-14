# Noctalia settings, mirrored from the GUI by the dmopp/settings-to-nix plugin
# (/home/leon/.local/state/noctalia/settings.toml). Every export overwrites this file.
#
# This file is your backup: keep it somewhere safe, for example in git.
#
# To restore, run this as your user in the directory of this file:
#   $(nix-build --no-out-link ./noctalia-settings.nix)/bin/noctalia-restore-settings
# It replaces settings.toml (the old one is kept as settings.toml.bak-<time>).
# Then restart Noctalia; it installs the plugins listed here again on startup.
{ pkgs ? import <nixpkgs> { } }:
let
  settings = {
    audio.spectrum_frame_rate = 120;
    bar = {
      default = {
        background_opacity = 0.59999998658895493;
        enabled = false;
      };
      left = {
        background_opacity = 0.4999999888241291;
        capsule_group = [
          {
            accordion = false;
            accordion_direction = "end";
            border_width = 1.0;
            enabled = true;
            fill = "surface_container";
            id = "left-island";
            members = [ "workspaces" ];
            opacity = 0.60000002384185791;
            padding = 8.0;
            widget_spacing = 10;
          }
          {
            accordion = false;
            accordion_direction = "end";
            border_width = 1.0;
            enabled = true;
            fill = "surface_container";
            id = "middle-island";
            members = [ "clock" "session" ];
            opacity = 0.80000001192092896;
            padding = 8.0;
            widget_spacing = 10;
          }
          {
            accordion = false;
            accordion_direction = "end";
            border_width = 1.0;
            enabled = true;
            fill = "surface_container";
            id = "right-island";
            members = [
              "network"
              "bluetooth"
              "volume"
              "brightness"
              "battery"
              "notifications"
              "tray"
              "session"
            ];
            opacity = 0.60000002384185791;
            padding = 8.0;
            widget_spacing = 10;
          }
          {
            accordion = false;
            accordion_direction = "end";
            border_width = 1.0;
            enabled = true;
            fill = "surface_container";
            id = "g1";
            members = [ "session" "clock" "weather" "date" ];
            opacity = 1.0;
            padding = 6.0;
          }
          {
            accordion = true;
            accordion_direction = "end";
            border_width = 1.0;
            enabled = false;
            fill = "surface_container";
            id = "g2";
            members = [ "audio_visualizer" "bar_2" "media" ];
            opacity = 0.0;
            padding = 6.0;
          }
          {
            accordion = true;
            accordion_direction = "end";
            border_width = 1.0;
            enabled = true;
            fill = "surface_container";
            id = "g3";
            members = [ "media" "bar_3" ];
            opacity = 1.0;
            padding = 6.0;
          }
        ];
        center = [ "taskbar" "updates" "group:g1" "bar_4" ];
        end = [
          "group:g3"
          "group:g2"
          "bar"
          "tray"
          "notifications"
          "clipboard"
          "network"
          "bluetooth"
          "volume"
          "battery"
        ];
        margin_edge = 6;
        margin_ends = 12;
        scale = 1.0500000081956387;
        start = [
          "launcher"
          "group:left-island"
          "spacer_3"
          "todo"
          "spacer_2"
          "active_window"
        ];
      };
      order = [ "left" "default" ];
    };
    bluetooth = {
      connect_when_enabled = true;
      connection_notifications = true;
    };
    calendar = {
      account = {
        arzt = {
          color = "#F0230B";
          name = "Arzt";
          path = "/home/leon/Dokumente/LocalCalendar/Arzt";
          type = "vdir";
        };
        geburtstage = {
          color = "#F0900B";
          name = "Geburtstage";
          path = "/home/leon/Dokumente/LocalCalendar/Geburtstage";
          type = "vdir";
        };
        local_calendar = {
          name = "Privat";
          path = "/home/leon/Dokumente/LocalCalendar/Privat";
          type = "vdir";
        };
        therapy = {
          color = "#7928B1";
          name = "Therapie";
          path = "/home/leon/Dokumente/LocalCalendar/Therapie";
          type = "vdir";
        };
        uni = {
          color = "primary_container";
          name = "Uni";
          path = "/home/leon/Dokumente/LocalCalendar/Uni";
          type = "vdir";
        };
      };
      enabled = true;
    };
    config_version = 20;
    control_center = {
      calendar = {
        show_events_location = true;
        show_week_numbers = true;
      };
      shortcuts = [
        {
          type = "wifi";
        }
        {
          type = "bluetooth";
        }
        {
          type = "caffeine";
        }
        {
          type = "notification";
        }
        {
          type = "power_profile";
        }
        {
          type = "dmopp/settings-to-nix:export";
        }
      ];
      width = 860;
    };
    desktop_widgets = {
      grid = {
        cell_size = 16;
        major_interval = 4;
        visible = true;
      };
      schema_version = 2;
      widget = { };
      widget_order = [ ];
    };
    idle = {
      behavior = {
        lock = {
          action = "lock";
          enabled = true;
          timeout = 60.0;
        };
        lock-and-suspend = {
          action = "lock_and_suspend";
          enabled = true;
          timeout = 500.0;
        };
        screen-off = {
          action = "screen_off";
          enabled = true;
          timeout = 180.0;
        };
      };
      behavior_order = [ "lock" "screen-off" "lock-and-suspend" ];
    };
    location.auto_locate = true;
    lockscreen = {
      blur_intensity = 0.24999999441206455;
      grace_period_seconds = 60;
      transition = [ "diamond" "honeycomb" "melt" ];
      wallpaper = "/home/leon/Bilder/Wallpapers/wallhaven-d6drqj.png";
    };
    lockscreen_widgets = {
      enabled = true;
      grid = {
        cell_size = 16;
        major_interval = 4;
        visible = true;
      };
      schema_version = 2;
      widget = {
        "lockscreen-login-box@eDP-1" = {
          box_height = 196.0;
          box_width = 810.0;
          cx = 960.55010986328125;
          cy = 879.8370361328125;
          output = "eDP-1";
          placement_height = 1080.0;
          placement_width = 1920.0;
          rotation = 0.0;
          settings = {
            background_color = "surface_container";
            background_opacity = 0.88;
            background_radius = 12.0;
            center_password_text = false;
            input_opacity = 1.0;
            input_radius = 6.0;
            layout = "regular";
            show_caps_lock = true;
            show_keyboard_layout = true;
            show_login_button = true;
            show_media = true;
            show_media_controls = true;
            show_password_reveal = true;
            show_session_buttons = true;
            show_unlock_hint = true;
            show_weather = true;
          };
          type = "login_box";
        };
        lockscreen-widget-0000000000000001 = {
          box_height = 320.0;
          box_width = 704.0;
          cx = 960.0;
          cy = 204.0;
          enabled = false;
          output = "eDP-1";
          placement_height = 1080.0;
          placement_width = 1920.0;
          rotation = 0.0;
          settings = {
            background = false;
            clock_style = "digital";
            color = "on_surface_variant";
            shadow = true;
          };
          type = "clock";
        };
        lockscreen-widget-0000000000000002 = {
          box_height = 448.0;
          box_width = 512.0;
          cx = 960.0;
          cy = 284.0;
          output = "eDP-1";
          placement_height = 1080.0;
          placement_width = 1920.0;
          rotation = 0.0;
          settings = {
            background = false;
            dateStyle = "bubble";
            dialStyle = "numbers";
            showSeconds = true;
            sides = 9;
          };
          type = "imkruma/cookie-clock:clock";
        };
      };
      widget_order = [
        "lockscreen-login-box@eDP-1"
        "lockscreen-widget-0000000000000001"
        "lockscreen-widget-0000000000000002"
      ];
    };
    plugin_settings = {
      "dmopp/nixos-updates".update_command = "update-flake";
      "dmopp/settings-to-nix".target_path = "/home/leon/etc/nixos/modules/home/desktop/noctalia-settings.nix";
      "icefish/phone-operate".show_device_name = true;
      "muhammadessam/network-control" = {
        panel_open_near_click = true;
        panel_placement = "attached";
      };
      "noctalia/bitwarden".server_url = "https://vault.bitwarden.eu";
      "raycursive/discord-voice".discord_binary = "/etc/profiles/per-user/leon/bin/vesktop";
      "yocraft/web-launcher" = {
        icon_provider = "duckduckgo";
        links = [
          "YouTube|https://youtube.com"
          "Tuta Mail | https://app.tuta.com/mail"
          "GitHub|https://github.com"
          "GitLab|https://gitlab.com"
        ];
      };
    };
    plugins.enabled = [
      "dmopp/nixos-updates"
      "dmopp/settings-to-nix"
      "noctalia/lyrics"
      "raycursive/discord-voice"
      "imkruma/cookie-clock"
      "3dprogramin/vscode"
      "yocraft/web-launcher"
      "nightwatch75/todo"
      "thaer99ob/default-apps"
      "icefish/phone-connect"
      "knyrps/nix-search"
      "noctalia/bitwarden"
    ];
    shell = {
      greeter_sync.auto_sync = true;
      keyboard_layout.custom_labels.German = "de";
      launcher.sort_by_usage = false;
      panel = {
        control_center_position = "auto";
        open_near_click_control_center = true;
      };
      polkit_agent = true;
      screenshot.directory = "/home/leon/Bilder/Screenshots";
      settings_window_translucent = true;
      umbriel_audio_provider_enabled = true;
      window_switcher = {
        mru = true;
        style = "compact";
      };
    };
    theme = {
      builtin = "Tokyo-Night";
      community_palette = "Oxocarbon";
      mode = "dark";
      templates = {
        builtin_ids = [ "kitty" "luciole" "umbriel" ];
        community_ids = [
          "discord"
          "vscode"
          "prismlauncher"
          "steam"
          "fastfetch"
          "obs"
          "thunderbird"
        ];
      };
      wallpaper_scheme = "soft";
    };
    wallpaper = {
      directory = "/home/leon/Bilder/Wallpapers";
      favorite = [
        {
          builtin_palette = "Tokyo-Night";
          palette_source = "builtin";
          path = "/home/leon/Bilder/Wallpapers/wallhaven-1qleqg.png";
          theme_mode = "dark";
        }
        {
          path = "/home/leon/Bilder/Wallpapers/wallhaven-1qodm3.png";
        }
        {
          path = "/home/leon/Bilder/Wallpapers/anime-anime-girls-2250868-wallhere.com.jpg";
        }
        {
          builtin_palette = "Tokyo-Night";
          palette_source = "builtin";
          path = "/home/leon/Bilder/Wallpapers/wallhaven-1qllv3.png";
          theme_mode = "dark";
        }
        {
          builtin_palette = "Tokyo-Night";
          palette_source = "builtin";
          path = "/home/leon/Bilder/Wallpapers/wallhaven-mlrk29.jpg";
          theme_mode = "dark";
        }
      ];
      transition = [ "diamond" "honeycomb" "vortex" ];
      transition_on_startup = false;
    };
    widget = {
      active_window = {
        empty_label = "Nichts";
        max_length = 210;
        show_empty_label = false;
        title_scroll = "on_hover";
      };
      audio_visualizer = {
        actions.left = "panel-open control-center media";
        show_when_idle = true;
      };
      bar = {
        hide_when_disconnected = true;
        type = "raycursive/discord-voice:bar";
      };
      bar_2 = {
        auto_size = true;
        enable_scroll = false;
        hide_when_idle = true;
        max_width = 356;
        show_glyph = false;
        type = "noctalia/lyrics:bar";
        width = 100;
      };
      bar_3 = {
        actions.left = "panel-open control-center media";
        display_mode = "lyrics";
        type = "noctalia/lyrics:bar";
      };
      bar_4.type = "icefish/phone-connect:bar";
      battery.hide_when_full = true;
      clock.actions = {
        left = "panel-toggle control-center start";
        right = "panel-open control-center calendar";
      };
      launcher = {
        custom_image = "/home/leon/Bilder/Icons/nix_rainbow.png";
        custom_image_colorize = true;
      };
      media = {
        album_art_only = true;
        art_size = 26;
        hide_when_no_media = true;
        rotate_album_art = false;
        show_progress = true;
        title_scroll = "always";
      };
      network.show_label = false;
      session.anchor = true;
      spacer_2.type = "spacer";
      spacer_3 = {
        length = 14;
        type = "spacer";
      };
      todo.type = "nightwatch75/todo:todo";
      tray.drawer = false;
      updates = {
        hide_when_up_to_date = true;
        highlight_color = "on_primary_container";
        type = "dmopp/nixos-updates:updates";
      };
      updates_2 = {
        hide_when_up_to_date = true;
        highlight_color = "on_primary_container";
        type = "dmopp/nixos-updates:updates";
      };
      volume.show_label = false;
      weather.show_condition = false;
    };
  };
  settingsToml = (pkgs.formats.toml { }).generate "noctalia-settings.toml" settings;
in
(pkgs.writeShellScriptBin "noctalia-restore-settings" ''
  set -eu
  PATH=${pkgs.coreutils}/bin:$PATH
  if [ -n "''${NOCTALIA_STATE_HOME:-}" ]; then
    dir="$NOCTALIA_STATE_HOME/noctalia"
  elif [ -n "''${XDG_STATE_HOME:-}" ]; then
    dir="$XDG_STATE_HOME/noctalia"
  else
    dir="$HOME/.local/state/noctalia"
  fi
  mkdir -p "$dir"
  if [ -e "$dir/settings.toml" ]; then
    backup="$dir/settings.toml.bak-$(date +%Y%m%d-%H%M%S)"
    cp "$dir/settings.toml" "$backup"
    echo "Previous settings saved to $backup"
  fi
  tmp=$(mktemp "$dir/.settings.toml.XXXXXX")
  cat ${settingsToml} > "$tmp"
  chmod 644 "$tmp"
  mv "$tmp" "$dir/settings.toml"
  # Skip the first-run wizard; it would write its own choices over the restored ones.
  touch "$dir/.setup-complete"
  echo "Noctalia settings restored to $dir/settings.toml."
  echo "Restart Noctalia so it installs the plugins from the restored settings."
'') // { inherit settings; }
