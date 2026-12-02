{ ... }:

{
  imports = [
    ../../modules/home/shell.nix
    ../../modules/home/development.nix
    ../../modules/home/applications.nix
  ];

  home.username = "leon";
  home.homeDirectory = "/home/leon";

  home.stateVersion = "26.05";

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

  programs.kitty = {
    enable = true;
  };

  programs.home-manager.enable = true;
}
