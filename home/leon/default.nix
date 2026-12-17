{ inputs, pkgs, ... }:

{
  imports = [
    ../../modules/home/shell.nix
    ../../modules/home/development.nix
    ../../modules/home/applications.nix
    ../../modules/home/kitty.nix

    ../../modules/home/desktop/noctalia.nix
    ../../modules/home/desktop/umbriel.nix
    inputs.noctalia.homeModules.default
    inputs.umbriel.homeModules.default
    inputs.luciole.homeModules.default
    inputs.nixcord.homeModules.nixcord
  ];

  home.username = "leon";
  home.homeDirectory = "/home/leon";

  home.stateVersion = "26.05";

  home.pointerCursor = {
      enable = true;
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Ice";
      size = 24;

      gtk.enable = true;
  };

  home.language.base = "de_DE.utf8";

  programs.git = {
    enable = true;

    settings = {
      user.name = "niieli";
      user.email = "96092663+niieli@users.noreply.github.com";

      init.defaultBranch = "main";
      pull.rebase = false;
      core.editor = "codium --wait";
    };
  };

  programs.home-manager.enable = true;
}
