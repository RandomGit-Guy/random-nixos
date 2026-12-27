{ inputs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    inputs.home-manager.nixosModules.default

    ../../modules/nixos/common.nix
  ];

  # misc.nix
  misc.enable = true;

  # boot.nix
  boot-grub.enable = true;
  boot-systemd.enable = false;

  # network.nix
  network-default.enable = true;
  network-laptop.enable = false;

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

  # sys-pkgs.nix
  sys-pkgs-default.enable = false;
  sys-pkgs-laptop.enable = true;

  # font.nix
  font.enable = true;

  # programs/

  ## bash.nix
  bash.enable = true;

  ## virtualisation.nix
  virtualbox.enable = false;
}
