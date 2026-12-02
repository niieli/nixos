{ ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      ../../modules/nixos/system.nix
      ../../modules/nixos/desktop.nix
      ../../modules/nixos/gaming.nix
    ];

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;

    users.leon = import ../../home/leon/default.nix;
  };
}
