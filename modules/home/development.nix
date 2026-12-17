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
        "nix.enableLanguageServer" = true;
      };
    };
  };
}