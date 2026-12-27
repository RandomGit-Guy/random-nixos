{ config, pkgs, ... }:

{
  imports = [
    ../../modules/home-manager/common.nix
  ];

  # pkgs.nix
  pkgs.enable = true;

  # cd.nix
  cd.enable = true;
 
  # programs/

  ## git.nix
  git.enable = true;

  ## virtualbox.nix
  virtualbox.enable = false;

  home = {
    stateVersion = "26.11";
    username = "randomguy";
    homeDirectory = "/home/randomguy";
  };

  programs.home-manager.enable = true;
}
