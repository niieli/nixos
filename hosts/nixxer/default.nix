{ inputs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../../modules/nixos/system.nix
    ../../modules/nixos/desktop.nix
    ../../modules/nixos/gaming.nix
    ../../modules/nixos/flatpak.nix
    ../../modules/nixos/home-manager.nix
    inputs.umbriel.nixosModules.default
    inputs.nix-flatpak.nixosModules.nix-flatpak
  ];

  networking.hostName = "nixxer";

  # Bootloader
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  programs.umbriel.enable = true;

  system.stateVersion = "26.11";
}
