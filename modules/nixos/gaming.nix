{ config, pkgs, ... }:

{
  programs.steam = {
    enable = true;
    package = pkgs.steamWithMillennium;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
    extraPackages = with pkgs; [ kdePackages.breeze ];
  };
}