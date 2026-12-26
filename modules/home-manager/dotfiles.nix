{ config, lib, pkgs, ... }:

let
  dotfiles = "${config.home.homeDirectory}/random-dotfiles/dotfiles";
  live = p: config.lib.file.mkOutOfStoreSymlink "${dotfiles}/${p}";
in
{
  xdg.enable = true;

  # ~
  home.file.".bashrc".source = live "bash/.bashrc";

  # ~/.config
  xdg.configFile."nvim".source = live "nvim/.config/nvim";
  xdg.configFile."fastfetch".source = live "fastfetch/.config/fastfetch";

  xdg.configFile."autostart".source = live "autostart/.config/autostart";
}
