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
  boot-grub.enable = false;
  boot-systemd.enable = true;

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
  display-gnome.enable = true;
  display-xfce.enable = false;

  # sys-pkgs.nix
  sys-pkgs-default.enable = true;
  sys-pkgs-laptop.enable = false;

  # font.nix
  font.enable = true;

  # programs/

  ## bash.nix
  bash.enable = true;

  ## virtualisation.nix
  virtualbox.enable = true;
}
