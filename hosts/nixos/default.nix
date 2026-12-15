{ inputs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      ../../modules/nixos/system.nix
      ../../modules/nixos/desktop.nix
      ../../modules/nixos/gaming.nix
      ../../modules/nixos/flatpak.nix
      ../../modules/nixos/home-manager.nix
      inputs.umbriel.nixosModules.default
      inputs.nix-flatpak.nixosModules.nix-flatpak
    ];

  # Hostname
  networking.hostName = "nixos";

  # Bootloader
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Bluetooth
  hardware.bluetooth.enable = true;
  hardware.bluetooth.powerOnBoot = true;

  programs.umbriel.enable = true;

  # Greeter Laptop-spezifische Einstellungen
  services.displayManager.noctalia-greeter.settings = {
    appearance.wallpapers."eDP-1" = {
      blur = 0.5;
      tint = 0.0;
    };

    output = {
      use_synced_settings = false;
      scales = "eDP-1:1.000";
      transforms = "eDP-1:normal";
    };
  };

  system.stateVersion = "26.05";
}
