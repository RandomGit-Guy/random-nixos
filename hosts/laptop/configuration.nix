{ inputs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    inputs.home-manager.nixosModules.default

    ../../modules/nixos/misc.nix
    ../../modules/nixos/boot.nix
    ../../modules/nixos/network.nix
    ../../modules/nixos/locale.nix
    ../../modules/nixos/user.nix
    ../../modules/nixos/keyboard.nix
    ../../modules/nixos/audio.nix
    ../../modules/nixos/display.nix
    ../../modules/nixos/pkgs.nix
    ../../modules/nixos/font.nix

    ../../modules/nixos/programs/bash.nix
  ];
  # misc.nix
  misc.enable = true;

  # boot.nix
  boot-grub.enable = grub;
  boot-systemd.enable = false;

  # network.nix
  network.enable = true;

  # locale.nix
  locale.enable = true;

  # user.nix
  user.enable = true;
  
  # keyboard.nix
  keyboard.enable = true;

  # audio.nix
  audio.enable = true;

  # display.nix
  display-gnome.enable = false;
  display-xfce.enable = true;

  # pkgs.nix
  pkgs.enable = true;

  # font.nix
  font.enable = true;

  # programs/

  ## bash.nix
  bash.enable = true;
}
