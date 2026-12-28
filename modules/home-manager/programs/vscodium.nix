{
  lib,
  config,
  pkgs,
  ...
}:

{
  options = { };

  config = lib.mkMerge [
    {
      programs.vscodium = {
        enable = true;
        profiles.default = {
          # JSON Dateien
          userSettings = ../../../assets/vscodium/settings.json;

          # Einstellungen
          mutableUserSettings = true;

          extensions = with pkgs.vscode-extensions; [
            vscodevim.vim
            arcticicestudio.nord-visual-studio-code
            jnoortheen.nix-ide
            yzhang.markdown-all-in-one
            mads-hartmann.bash-ide-vscode
            llvm-vs-code-extensions.vscode-clangd
          ];
          enableExtensionUpdateCheck = true;
        };
      };
    }
  ];
}
