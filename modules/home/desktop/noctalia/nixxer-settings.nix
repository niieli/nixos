# Noctalia settings, mirrored from the GUI by the dmopp/settings-to-nix plugin
# (/home/leon/.local/state/noctalia/settings.toml). Every export overwrites this file.
#
# This file is your backup: keep it somewhere safe, for example in git.
#
# To restore, run this as your user in the directory of this file:
#   $(nix-build --no-out-link ./nixxer-settings.nix)/bin/noctalia-restore-settings
# It replaces settings.toml (the old one is kept as settings.toml.bak-<time>).
# Then restart Noctalia; it installs the plugins listed here again on startup.
{ pkgs ? import <nixpkgs> { } }:
let
  settings = {
    audio.spectrum_frame_rate = 120;
    bar.left = {
      background_opacity = 0.3999999910593033;
      capsule_group = [
        {
          accordion = false;
          accordion_direction = "end";
          border_width = 1.0;
          enabled = true;
          fill = "surface_container";
          id = "g1";
          members = [ "bar_2" "tray" "output_volume" ];
          opacity = 0.4000000059604645;
          padding = 6.0;
        }
        {
          accordion = true;
          accordion_direction = "end";
          border_width = 1.0;
          enabled = true;
          fill = "surface_container";
          id = "g2";
          members = [ "media" "bar_5" ];
          opacity = 0.44999998807907104;
          padding = 6.0;
        }
      ];
      capsule_thickness = 0.749999986961484;
      center = [ "bar_4" "updates" "clock" "date" "bar_3" ];
      end = [ "group:g2" "group:g1" "notifications" ];
      font_family = "DejaVu Sans";
      font_weight = 400;
      margin_edge = 4;
      margin_ends = 24;
      panel_overlap = 0;
      radius = 20;
      start = [ "launcher" "taskbar" ];
      thickness = 32;
    };
    calendar.enabled = true;
    config_version = 20;
    control_center = {
      calendar.show_week_numbers = true;
      hidden_tabs = [ "monitor" "power" ];
      shortcuts = [
        {
          type = "caffeine";
        }
        {
          type = "nightlight";
        }
        {
          type = "notification";
        }
        {
          type = "dmopp/settings-to-nix:export";
        }
      ];
    };
    idle = {
      behavior = {
        lock = {
          action = "lock";
          enabled = true;
          timeout = 180.0;
        };
        lock-and-suspend = {
          action = "lock_and_suspend";
          enabled = true;
          timeout = 1500.0;
        };
        screen-off = {
          action = "screen_off";
          enabled = true;
          timeout = 500.0;
        };
      };
      behavior_order = [ "lock" "screen-off" "lock-and-suspend" ];
    };
    location.auto_locate = true;
    lockscreen = {
      transition = [ "diamond" "honeycomb" "stripes" ];
      wallpaper = "";
    };
    lockscreen_widgets = {
      enabled = true;
      grid = {
        cell_size = 24;
        major_interval = 4;
        visible = true;
      };
      schema_version = 2;
      widget = {
        "lockscreen-login-box@DP-2" = {
          box_height = 196.0;
          box_width = 810.0;
          cx = 960.0;
          cy = 898.0;
          output = "DP-2";
          placement_height = 1080.0;
          placement_width = 1920.0;
          rotation = 0.0;
          settings = {
            background_color = "surface_container";
            background_opacity = 0.75;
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
        "lockscreen-login-box@DP-3" = {
          box_height = 196.0;
          box_width = 810.0;
          cx = 960.0;
          cy = 898.0;
          enabled = false;
          output = "DP-3";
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
        "lockscreen-login-box@HDMI-A-1" = {
          box_height = 196.0;
          box_width = 810.0;
          cx = 960.0;
          cy = 898.0;
          enabled = false;
          output = "HDMI-A-1";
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
        "lockscreen-login-box@eDP-1" = {
          box_height = 196.0;
          box_width = 810.0;
          cx = 960.5501098632812;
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
        lockscreen-widget-0000000000000003 = {
          box_height = 432.0;
          box_width = 432.0;
          cx = 960.0;
          cy = 252.0;
          output = "DP-2";
          placement_height = 1080.0;
          placement_width = 1920.0;
          rotation = 0.0;
          settings = {
            background = false;
            dateStyle = "bubble";
            dialStyle = "numbers";
          };
          type = "imkruma/cookie-clock:clock";
        };
      };
      widget_order = [
        "lockscreen-login-box@eDP-1"
        "lockscreen-widget-0000000000000001"
        "lockscreen-widget-0000000000000002"
        "lockscreen-login-box@DP-2"
        "lockscreen-login-box@DP-3"
        "lockscreen-login-box@HDMI-A-1"
        "lockscreen-widget-0000000000000003"
      ];
    };
    notification = {
      background_opacity = 0.8499999810010195;
      layer = "top";
    };
    plugin_settings = {
      "dmopp/nixos-updates" = {
        flake_dir = "/home/leon/etc/nixos";
        update_command = "update-flake && update";
      };
      "dmopp/settings-to-nix".target_path = "/home/leon/etc/nixos/modules/home/desktop/noctalia/nixxer-settings.nix";
      "nightwatch75/todo".todo_folder = "/home/leon/etc/nixos/assets/Todos";
    };
    plugins.enabled = [
      "noctalia/bitwarden"
      "imkruma/cookie-clock"
      "thaer99ob/default-apps"
      "raycursive/discord-voice"
      "noctalia/lyrics"
      "knyrps/nix-search"
      "dmopp/nixos-updates"
      "icefish/phone-connect"
      "nightwatch75/todo"
      "3dprogramin/vscode"
      "yocraft/web-launcher"
      "dmopp/settings-to-nix"
      "noctalia/umbriel-companion"
    ];
    shell = {
      avatar_path = "/home/leon/etc/nixos/assets/Icons/John-Kafka-anime-anime-girls-2302260-wallhere.com.jpg";
      font_family = "JetBrains Mono Medium";
      greeter_sync.auto_sync = false;
      launcher.pinned = [ "tuta" "thunderbird" ];
      panel = {
        open_near_click_control_center = true;
        transparency_mode = "glass";
      };
      polkit_agent = true;
      screen_time_enabled = true;
      screenshot.directory = "/home/leon/Bilder/Screenshots";
      settings_window_translucent = true;
      telemetry_enabled = true;
      umbriel_audio_provider_enabled = true;
      window_switcher = {
        mru = true;
        style = "compact";
      };
    };
    theme = {
      builtin = "Tokyo-Night";
      mode = "dark";
      templates = {
        builtin_ids = [ "gtk3" "gtk4" "kcolorscheme" "kitty" "luciole" "umbriel" ];
        community_ids = [
          "ungoogled-chromium"
          "discord"
          "zapfast"
          "vscode"
          "prismlauncher"
          "fastfetch"
          "obs"
          "thunderbird"
        ];
      };
      wallpaper_scheme = "vibrant";
    };
    wallpaper = {
      directory = "/home/leon/etc/nixos/assets/Wallpapers";
      favorite = [
        {
          builtin_palette = "Tokyo-Night";
          palette_source = "builtin";
          path = "/home/leon/etc/nixos/assets/Wallpapers/wallhaven-7jmq8v.jpg";
          theme_mode = "dark";
        }
      ];
      transition = [ "diamond" "honeycomb" "melt" "stripes" ];
    };
    widget = {
      audio_visualizer = {
        bands = 38;
        width = 345;
      };
      bar = {
        actions.left = "panel-toggle control-center media";
        display_mode = "lyrics";
        type = "noctalia/lyrics:bar";
      };
      bar_2 = {
        glyph = "brand-discord-filled";
        hide_when_disconnected = true;
        show_channel_name = false;
        type = "raycursive/discord-voice:bar";
      };
      bar_3 = {
        capsule_opacity = 0.4;
        type = "icefish/phone-connect:bar";
      };
      bar_4 = {
        scroll_cycles_layout = false;
        type = "noctalia/umbriel-companion:bar";
      };
      bar_5 = {
        actions.left = "panel-toggle control-center media";
        display_mode = "lyrics";
        type = "noctalia/lyrics:bar";
      };
      clock = {
        actions.left = "panel-toggle control-center start";
        anchor = true;
        capsule = true;
        capsule_opacity = 0.7000000000000001;
        capsule_radius = "auto";
      };
      date = {
        capsule = true;
        capsule_opacity = 0.4;
      };
      launcher = {
        custom_image = "/home/leon/etc/nixos/assets/Icons/nix_rainbow.png";
        custom_image_colorize = true;
      };
      media = {
        album_art_only = true;
        art_size = 22;
        hide_when_no_media = true;
      };
      network.show_label = false;
      notifications = {
        capsule = true;
        capsule_opacity = 0.4;
      };
      output_volume.show_label = false;
      taskbar = {
        group_by_workspace = true;
        hide_empty_workspaces = true;
        icon_scale = 1.1;
        inactive_opacity = 0.6;
      };
      tray = {
        capsule = true;
        capsule_opacity = 0.4;
        drawer_background_opacity = 1.0;
      };
      updates = {
        capsule = true;
        capsule_opacity = 0.4;
        hide_when_up_to_date = false;
        highlight_color = "primary";
        type = "dmopp/nixos-updates:updates";
      };
      volume.show_label = false;
      workspaces = {
        capsule = true;
        capsule_opacity = 0.6;
      };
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
