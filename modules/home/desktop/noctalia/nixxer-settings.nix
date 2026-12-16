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
    bar.left = {
      radius = 50;
      scale = 1.0000000074505806;
    };
    config_version = 20;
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
    lockscreen.wallpaper = "";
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
    plugin_settings = {
      "dmopp/nixos-updates".flake_dir = "/home/leon/etc/nixos";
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
    ];
    shell = {
      avatar_path = "/home/leon/etc/nixos/assets/Icons/John-Kafka-anime-anime-girls-2302260-wallhere.com.jpg";
      font_family = "DejaVu Sans";
      greeter_sync.auto_sync = false;
      polkit_agent = true;
      telemetry_enabled = true;
    };
    theme = {
      mode = "dark";
      templates = {
        builtin_ids = [ "kitty" "luciole" "umbriel" ];
        community_ids = [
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
    };
    widget.launcher.custom_image = "/home/leon/etc/nixos/assets/Icons/nix_rainbow.png";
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
