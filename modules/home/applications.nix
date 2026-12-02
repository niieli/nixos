{ config, pkgs, ... }:

{
  home.packages = with pkgs; [
    # Internetz
    librewolf
    discord
    spotify
    thunderbird
    whatsapp-electron
    tutanota-desktop

    # Office stuff
    libreoffice
    mission-center
    kdePackages.kate
    kdePackages.dragon

    # IDEs
    clion
    rider
    pycharm

    # Sonstige Programme
    wine
    (python313.withPackages (ps: [
      ps.dbus-next
    ]))
  ];
}