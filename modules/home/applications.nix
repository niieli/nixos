{ config, pkgs, ... }:

{
  programs.luciole.enable = true;

  services.kdeconnect.enable = true;

  home.packages = with pkgs; [
    # Internetz
    librewolf
    #discord
    #vesktop
    spotify
    thunderbird
    zapfast
    tutanota-desktop

    # Office stuff
    libreoffice
    mission-center
    kdePackages.kate
    kdePackages.dragon
    kdePackages.kwallet
    kdePackages.kwalletmanager
    kdePackages.gwenview
    kdePackages.kamoso
    #kdePackages.partitionmanager #seems broken

    # IDEs
    clion
    rider
    pycharm

    # Sonstige Programme
    wine
    (python313.withPackages (ps: [
      ps.dbus-next
    ]))
    ente-auth
    bitwarden-cli
  ];

  # Fix Tuta not launching via Noctalia Launcher
  xdg.desktopEntries.tuta = {
    name = "Tuta";
    comment = "Secure Email";
    exec = "tutanota-desktop --password-store=gnome-libsecret %U";
    icon = "tutanota-desktop";
    terminal = false;
    type = "Application";
    categories = [ "Network" ];
    mimeType = [ "x-scheme-handler/mailto" ];
  };

  # Hide the broken Tuta desktop (the one that doesnt launch)
  xdg.desktopEntries.tutanota-desktop = {
    name = "Tuta";
    noDisplay = true;
  };

  programs.nixcord = {
    enable = true;
    discord.enable = false;
    discord.phoenix = {
      enable = true;
      # sunbird = {
      #   enable = true;
      #   config.plugins.call-timer.enable = true;
      #   config.plugins.ctrl-enter-send.enable = true;
      #   userPlugins.my-plugin = ./my-plugin.js;
      #   config.plugins.my-plugin.enable = true;
      # };
    };
  };

}