{
  config,
  lib,
  pkgs,
  ...
}:

{
  options = {
    home-pkgs-default.enable = lib.mkEnableOption "home-pkgs-default";

    home-pkgs-laptop.enable = lib.mkEnableOption "home-pkgs-laptop";
  };

  config = lib.mkMerge [
    {
      home.packages = with pkgs; [
        wget
        alsa-utils
        exfatprogs
        tree-sitter
        unzip
        ripgrep
        fastfetch
        neovim

        btop
        starship
        keepassxc
        gpodder
        localsend
        easytag
        gimp
        inkscape
      ];
    }

    (lib.mkIf config.home-pkgs-default.enable {
      home.packages = with pkgs; [
        libreoffice
        discord
        mgba
        gnome-extension-manager
      ];
    })

    (lib.mkIf config.home-pkgs-laptop.enable {
      home.packages = with pkgs; [
        abcde
        flac
      ];
    })
  ];
}
