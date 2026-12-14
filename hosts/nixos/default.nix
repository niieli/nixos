{ inputs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      ../../modules/nixos/system.nix
      ../../modules/nixos/desktop.nix
      ../../modules/nixos/gaming.nix
      ../../modules/nixos/flatpak.nix
      inputs.umbriel.nixosModules.default
      inputs.nix-flatpak.nixosModules.nix-flatpak
    ];

  programs.umbriel.enable = true;

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;

    backupFileExtension = "backup";

    extraSpecialArgs = {
      inherit inputs;
    };

    users.leon = import ../../home/leon/default.nix;
  };

  # If something happens ggs
  nixpkgs.config.permittedInsecurePackages = [
    "clion-2026.2.4.1"
    "rider-2026.2.4"
  ];
}
