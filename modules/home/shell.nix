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
      update = "nh os switch";
      cleanup = "nh clean all";
    };

    initContent = ''
      fastfetch
    '';
  };

  programs.starship.enable = true;
}