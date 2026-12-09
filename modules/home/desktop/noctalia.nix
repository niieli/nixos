{ pkgs, lib, ... }:

let
  noctaliaSettings = import ./noctalia-settings.nix {
    inherit pkgs;
  };
in
{
  programs.noctalia = {
    enable = true;
    settings = lib.recursiveUpdate noctaliaSettings.settings {
      bar = {
        order = [ "left" ];
        default.enabled = false;

        left.center = [
          "taskbar"
          "updates"
          "group:g1"
        ];
      };
    };
  };
}