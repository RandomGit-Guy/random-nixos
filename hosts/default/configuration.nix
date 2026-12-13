{ inputs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    inputs.home-manager.nixosModules.default

    ../../modules/nixos/misc.nix
    ../../modules/nixos/boot-grub.nix
    ../../modules/nixos/boot-systemd.nix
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
  misc.enable = true;
  boot-grub.enable = false;
  boot-systemd.enable = true;
  network.enable = true;
  locale.enable = true;
  user.enable = true;
  keyboard.enable = true;
  audio.enable = true;
  display.enable = true;
  pkgs.enable = true;
  font.enable = true;

  bash.enable = true;
}
