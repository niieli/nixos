{ config, pkgs, ... }:

{
  # Bluetooth
  hardware.bluetooth.enable = true;
  hardware.bluetooth.powerOnBoot = true;

  # Firmware updates
  services.fwupd.enable = true;

  # KDE Plasma
  services.xserver.enable = true;
  services.displayManager.plasma-login-manager.enable = false;
  services.desktopManager.plasma6.enable = true;

  
  services.displayManager.noctalia-greeter = {
    enable = true;

    settings = {
      # Standard-Session
      session.default = "Umbriel";

      # Erscheinungsbild
      appearance = {
        scheme = "Synced";
        theme_mode = "dark";
        corner_radius_scale = 1.0;
        font_family = "Noto Sans";
        hide_logo = true;
        wallpaper = {
          blur = 0.5;
          tint = 0.0;
        };

        wallpapers."eDP-1" = {
          blur = 0.5;
          tint = 0.0;
        };

        palette = {
          error = "#F7768E";
          hover = "#9ECE6A";
          on_error = "#16161E";
          on_hover = "#16161E";
          on_primary = "#16161E";
          on_secondary = "#16161E";
          on_surface = "#C0CAF5";
          on_surface_variant = "#9AA5CE";
          on_tertiary = "#16161E";
          outline = "#353D57";
          primary = "#7AA2F7";
          secondary = "#BB9AF7";
          shadow = "#15161E";
          surface = "#1A1B26";
          surface_variant = "#24283B";
          tertiary = "#9ECE6A";
        };
      };

      # Bildschirm
      output = {
        use_synced_settings = false;
        scales = "eDP-1:1.000";
        transforms = "eDP-1:normal";
      };

      # Eingabe
      cursor.size = 24;
      keyboard.layout = "de";
    };

    cursorTheme = {
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Ice";
    };
  };


  # Keyboard layout
  services.xserver.xkb = {
    layout = "de";
    variant = "";
  };

  console.keyMap = "de";

  # Printing
  services.printing.enable = true;

  # Audio
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };
}