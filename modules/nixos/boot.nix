{ lib, config, pkgs, ... }:

{ 
  options = {
    boot.enable =
      lib.mkEnableOption "boot";
  };

  config = lib.mkIf config.boot.enable {
    boot = {
      kernelPackages = pkgs.linuxPackages_latest;
      loader = {
        systemd-boot.enable = true;
        efi.canTouchEfiVariables = true;
      };
    };
  };
}
