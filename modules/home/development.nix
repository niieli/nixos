{ config, pkgs, ... }:

{
  home.packages = with pkgs; [
    clang
    clang-tools
    cmake
    gnumake
    nixd
  ];

  programs.vscodium = {
    enable = true;

    profiles.default = {
      extensions = with pkgs.vscode-extensions; [
        catppuccin.catppuccin-vsc
        jnoortheen.nix-ide
        pkief.material-icon-theme
        llvm-vs-code-extensions.vscode-clangd
        illixion.vscode-vibrancy-continued #Funktioniert irgendwie nicht :/
        saoudrizwan.claude-dev #Für Uni
        tomoki1207.pdf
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
        "vscode_vibrancy.type" = "transparent";
        "vscode_vibrancy.opacity" = 0.85; 
        #"vscode_vibrancy.blur" = 0.5; Gibt es nicht
        "nix.enableLanguageServer" = true;
      };
    };
  };
}