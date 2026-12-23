{ inputs, pkgs, lib, hostName, ... }:

{
  programs.luciole.enable = true;

  services.kdeconnect.enable = true;

  home.packages = (with pkgs; [
    # Internet
    librewolf
    spotify
    thunderbird
    zapfast
    tutanota-desktop

    # Office
    libreoffice
    mission-center
    kdePackages.kate
    kdePackages.dragon
    kdePackages.gwenview
    kdePackages.kamoso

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
    krita
    inputs.helium-browser.packages."${pkgs.stdenv.hostPlatform.system}".helium
    adw-gtk3
    nwg-look
    qt6Packages.qt6ct
    kdePackages.kiriki
    kdePackages.kdiamond
    ente-desktop
  ])

  # Nur nixxer
  ++ lib.optionals (hostName == "nixxer") (with pkgs; [
    deadlock-mod-manager
    retroarch
  ]);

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
    discord.electron.enable = false;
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

  gtk = {
    enable = true;

    theme = {
      name = "adw-gtk3";
      package = pkgs.adw-gtk3;
    };
  };

  home.sessionVariables = {
    QT_QPA_PLATFORMTHEME = "qt6ct";
  };
}