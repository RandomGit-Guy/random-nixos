{ ... }:

{
  options = {
    boot-grub.enable =
      lib.mkEnableOption "boot-grub";
  };

  config = lib.mkIf config.boot-grub.enable {
    boot = {
      kernelPackages = pkgs.linuxPackages_latest;
      loader.grub = {
        enable = true;
        device = "/dev/sda";
      };
    };
  };
}
