{ pkgs, lib, hostName, ... }:

let
  noctaliaSettings = import ./noctalia-settings.nix {
    inherit pkgs;
  };

  hostSettings = import (./noctalia + "/${hostName}.nix") {};
in
{
  programs.noctalia = {
    enable = true;
    settings = lib.recursiveUpdate noctaliaSettings.settings hostSettings;
  };
}