{ inputs, lib, pkgs, ... }:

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
    inputs.lanzaboote.nixosModules.lanzaboote
  ];

  networking.hostName = "nixxer";

  # Mah drives
  fileSystems."/smol" = {
    device = "/dev/disk/by-uuid/e11fd75e-95be-4222-9b85-4b374984cc39";
    fsType = "ext4";
    options = [ "nofail" "x-gvfs-show" "x-gvfs-name=Smol" ];
  };

  fileSystems."/mnt/BIIGG" = {
    device = "/dev/disk/by-uuid/014b4d38-dfdf-4a74-add9-4fbbd68f0f1e";
    fsType = "ext4";
    options = [ "nofail" "x-gvfs-show" "x-gvfs-name=BIIGG" ];
  };

  fileSystems."/mnt/Backup" = {
    device = "/dev/disk/by-uuid/8b7aa0ee-787d-400a-b77b-8bc286fd4d95";
    fsType = "btrfs";
    options = [ "nofail" "x-gvfs-show" "x-gvfs-name=Backup" ];
  };

  # winslop🥀
  fileSystems."/mnt/Windows" = {
    device = "/dev/disk/by-uuid/341282071281CDF4";
    fsType = "ntfs";
    options = [ "ro" "nofail" "x-gvfs-show" "x-gvfs-name=Windows" ];
  };

  # Bootloader
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.systemd-boot.edk2-uefi-shell.enable = false;
  boot.loader.systemd-boot.consoleMode = "max";

  # Lanzaboote
  boot.loader.systemd-boot.enable = lib.mkForce false;

  boot.lanzaboote = {
    enable = true;
    pkiBundle = "/var/lib/sbctl";
  };

  environment.systemPackages = [ pkgs.sbctl ];

  programs.umbriel.enable = true;

  system.stateVersion = "26.11";
}
