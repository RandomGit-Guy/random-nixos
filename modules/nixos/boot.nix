{ lib, config, pkgs, ... }:

{
  options = {
    boot-grub.enable =
      lib.mkEnableOption "boot-grub";

    boot-systemd.enable =
      lib.mkEnableOption "boot-systemd";
  };

  config = lib.mkMerge [
    boot = {
      kernelPackages = pkgs.linuxPackages_latest;

      (lib.mkIf config.boot-grub.enable
      {
        loader.grub = {
          enable = true;
          device = "/dev/disk/by-label/nixos";
        };
      })

      (lib.mkIf config.boot-systemd.enable
      {
        loader = {
          systemd-boot.enable = true;
          efi.canTouchEfiVariables = true;
        };
      })

    };
  ];
}
