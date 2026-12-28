{ config, lib, ... }:

let
  dotfiles = "${config.home.homeDirectory}/random-nixos/dotfiles";
  live = p: config.lib.file.mkOutOfStoreSymlink "${dotfiles}/${p}";
in
{
  options = {};

  config = lib.mkMerge [
    {
      xdg.enable = true;
      
      # ~
      home.file.".bashrc".source = live "bash/.bashrc";

      # ~/.config
      xdg.configFile."nvim".source = live "nvim/.config/nvim";
      xdg.configFile."fastfetch".source = live "fastfetch/.config/fastfetch";

      xdg.configFile."autostart".source = live "autostart/.config/autostart";
    }
  ];
}
