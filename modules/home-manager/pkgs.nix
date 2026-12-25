{ config, lib, pkgs, ... }:

{
  options.pkgs.enable =
    lib.mkEnableOption "home-pkgs";

  config = lib.mkIf config.pkgs.enable {
    home.packages = with pkgs; [
      wget
      alsa-utils
      exfatprogs
      stow
      tree-sitter
      nodejs
      gcc
      clang
      unzip
      lazygit
      fastfetch
      lmstudio

      librewolf
      libreoffice
      discord
      btop
      starship
      lazygit
      keepassxc
      mgba
      gpodder
      localsend
      vscodium
      easytag
      gnome-extension-manager
      cisco-packet-tracer_9
      easyeffects
    ];
  };
}
