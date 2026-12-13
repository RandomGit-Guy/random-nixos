{ config, pkgs, ... }:

{
  imports = [
    ../../modules/home-manager/pkgs.nix

    ../../modules/home-manager/programs/git.nix
    ../../modules/home-manager/programs/abcde.nix
  ];

  # pkgs.nix
  pkgs.enable = true;
 
  # programs/

  ## git.nix
  git.enable = true;

  ## abcde.nix
  abcde.enable = false;

  home = {
    stateVersion = "26.11";
    username = "randomguy";
    homeDirectory = "/home/randomguy";
  };

  programs.home-manager.enable = true;
}
