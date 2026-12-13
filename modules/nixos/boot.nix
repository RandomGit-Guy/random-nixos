{ lib, config, pkgs, ... }:

{
  options = {
    boot-grub.enable =
      lib.mkEnableOption "boot-grub";

    boot-systemd.enable =
      lib.mkEnableOption "boot-systemd";
  };

  config = lib.mkMerge [
    (lib.mkIf config.boot-grub.enable {
      boot = {
        kernelPackages = pkgs.linuxPackages_latest;
        loader.grub = {
	  enable = true;
	  device = "/dev/sda";
	};
      };
    });

    (lib.mkIf config.boot-systemd.enable {
      boot = {
        kernelPackages = pkgs.linuxPackages_latest;
        loader = {
          systemd-boot.enable = true;
          efi.canTouchEfiVariables = true;
        };
      };
    });
  ];
}
