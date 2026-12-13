{ lib, config, pkgs, ... }:

{ 
  options = {
    boot-systemd.enable =
      lib.mkEnableOption "boot-systemd";
  };

  config = lib.mkIf config.boot-systemd.enable {
    boot = {
      kernelPackages = pkgs.linuxPackages_latest;
      loader = {
        systemd-boot.enable = true;
        efi.canTouchEfiVariables = true;
      };
    };
  };
}
