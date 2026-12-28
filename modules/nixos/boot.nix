{ lib, config, pkgs, ... }:

{
  options = {
    boot-grub.enable = 
      lib.mkEnableOption "boot-grub";

    boot-systemd.enable = 
      lib.mkEnableOption "boot-systemd";
  };

  config = lib.mkMerge [
    {
      boot.kernelPackages = pkgs.linuxPackages_latest;

      boot.loader.grub.enable = config.boot-grub.enable;
      boot.loader.systemd-boot.enable = config.boot-systemd.enable;
    }

    (lib.mkIf config.boot-grub.enable {
      boot.loader.grub.device = "/dev/sda"; # besser: /dev/disk/by-id/...
    })

   (lib.mkIf config.boot-systemd.enable {
      boot.loader.efi.canTouchEfiVariables = true;
    })
  ];
}

