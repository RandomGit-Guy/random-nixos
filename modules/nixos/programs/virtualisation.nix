{ lib, config, pkgs, ... }:

{
  options.virtualbox.enable =
    lib.mkEnableOption "virtualbox";

  config = lib.mkIf config.virtualbox.enable {
    virtualisation = {
      virtualbox = {
        host.enable = true;
        host.enableExtensionPack = true;
      };
    };
  };
}
