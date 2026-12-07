{ config, pkgs, ... }:

{
  imports = [
    ../../modules/home-manager/pkgs.nix

    ../../modules/home-manager/programs/git.nix
  ];
  pkgs.enable = true;

  git.enable = true;

  home = {
    stateVersion = "26.11";
    username = "randomguy";
    homeDirectory = "/home/randomguy";
  };

  programs.home-manager.enable = true;
}
