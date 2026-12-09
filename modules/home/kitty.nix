{ config, pkgs, lib, ... }:

{
  programs.kitty = {
    enable = true;
    settings = {
      confirm_os_window_close = 0;
      shell = "${pkgs.zsh}/bin/zsh";
      #hide_window_decorations = "yes";
      dynamic_background_opacity = true;
      enable_audio_bell = false;
      mouse_hide_wait = "-1.0";
      window_padding_width = 10;
      background_opacity = "0.5";
      background_blur = 5;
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