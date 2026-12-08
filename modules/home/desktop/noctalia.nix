{ pkgs, ... }:

let
  noctaliaSettings = import ./noctalia-settings.nix {
    inherit pkgs;
  };
in
{
  programs.noctalia = {
    enable = true;
    settings = noctaliaSettings.settings;
  };
}