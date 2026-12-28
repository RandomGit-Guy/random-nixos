{ config, pkgs, ... }:

{
  imports = [
    ../../modules/home-manager/common.nix
  ];

  # home-pkgs.nix
  home-pkgs-default.enable = false;
  home-pkgs-laptop.enable = true;


  home = {
    stateVersion = "26.11";
    username = "randomguy";
    homeDirectory = "/home/randomguy";
  };

  programs.home-manager.enable = true;
}
