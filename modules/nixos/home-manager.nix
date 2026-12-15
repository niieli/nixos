{ config, inputs, ... }:

{
  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;

    backupFileExtension = "backup";

    extraSpecialArgs = {
      inherit inputs;
      hostName = config.networking.hostName;
    };

    users.leon = import ../../home/leon/default.nix;
  };
}