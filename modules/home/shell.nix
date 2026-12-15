{ config, pkgs, ... }:

{
  programs.zsh = {
    enable = true;

    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    history = {
      size = 10000;
      save = 10000;
      share = true;
      ignoreDups = true;
    };

    shellAliases = {
      ll = "ls -lah";
      update = "sudo nixos-rebuild switch --flake /etc/nixos#$(hostname)";
      cleanup = "nh clean all";
      update-flake = "cd /etc/nixos && nix flake update";
    };

    initContent = ''
      fastfetch
    '';
  };

  programs.starship.enable = true;
}