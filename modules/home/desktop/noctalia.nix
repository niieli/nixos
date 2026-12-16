{ pkgs, lib, hostName, ... }:

let
  # Vollständige Einstellungen aus Settings to Nix
  exportedSettings = import (./noctalia + "/${hostName}-settings.nix") {
    inherit pkgs;
  };

  # Wenige manuelle Ergänzungen
  hostSettings = import (./noctalia + "/${hostName}.nix") {};
in
{
  programs.noctalia = {
    enable = true;
    settings = lib.recursiveUpdate exportedSettings.settings hostSettings;
  };
}