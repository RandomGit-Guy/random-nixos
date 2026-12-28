{ inputs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    inputs.home-manager.nixosModules.default

    ../../modules/nixos/common.nix
  ];

  # boot.nix
  boot-grub.enable = false;
  boot-systemd.enable = true;

  # network.nix
  nwhost-default.enable = true;
  nwhost-laptop.enable = false;

  # display.nix
  display-gnome.enable = true;
  display-xfce.enable = false;

  # sys-pkgs.nix
  sys-pkgs-default.enable = true;
  sys-pkgs-laptop.enable = false;


  # programs/

  ## virtualisation.nix
  virtualbox.enable = true;
}
