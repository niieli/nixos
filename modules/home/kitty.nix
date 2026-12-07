{ config, pkgs, lib, ... }:

{
  programs.kitty = {
    enable = true;
    settings = {
      confirm_os_window_close = 0;
      shell = "${pkgs.zsh}/bin/zsh";
      #hide_window_decorations = "yes";
    };

    extraConfig = ''
      include current-theme.conf
    '';
  };

  home.activation.setDefaultTerminal =
    lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      run ${pkgs.kdePackages.kconfig}/bin/kwriteconfig6 \
        --file kdeglobals \
        --group General \
        --key TerminalApplication kitty

      run ${pkgs.kdePackages.kconfig}/bin/kwriteconfig6 \
        --file kdeglobals \
        --group General \
        --key TerminalService kitty.desktop
    '';
}