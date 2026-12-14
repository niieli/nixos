{ config, pkgs, ... }:

{
  home.packages = with pkgs; [
    clang
    clang-tools
    cmake
    gnumake
  ];

  programs.vscodium = {
    enable = true;

    profiles.default = {
      extensions = with pkgs.vscode-extensions; [
        catppuccin.catppuccin-vsc
        jnoortheen.nix-ide
        pkief.material-icon-theme
        llvm-vs-code-extensions.vscode-clangd
        #illixion.vscode-vibrancy-continued #Funktioniert irgendwie nicht :/
        saoudrizwan.claude-dev #Für Uni
      ];

      userSettings = {
        "workbench.iconTheme" = "material-icon-theme";
        "workbench.colorTheme" = "Catppuccin Mocha";
        "window.newWindowProfile" = null;
        "clangd.path" = "/etc/profiles/per-user/leon/bin/clangd";
        "clangd.arguments" = [
          "--background-index"
          "--clang-tidy"
        ];
        #"vscode_vibrancy.type" = "transparent";
        #"vscode_vibrancy.opacity" = 0.85; 
      };
    };
  };
}