{ inputs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    inputs.home-manager.nixosModules.default

    ../../modules/nixos/common.nix
  ];

  # boot.nix
  boot-grub.enable = true;
  boot-systemd.enable = false;

  # network.nix
  nwhost-default.enable = true;
  nwhost-laptop.enable = false;

  # display.nix
  display-gnome.enable = false;
  display-xfce.enable = true;

  # sys-pkgs.nix
  sys-pkgs-default.enable = false;
  sys-pkgs-laptop.enable = true;


  # programs/

  ## virtualisation.nix
  virtualbox.enable = false;
}
