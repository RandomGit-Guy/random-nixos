{ lib, config, ... }:

{
  options = {
    virtualbox.enable = lib.mkEnableOption "virtualbox";
  };

  config = lib.mkMerge [
    { }

    (lib.mkIf config.virtualbox.enable {
      virtualisation = {
        virtualbox = {
          host.enable = true;
          host.enableExtensionPack = true;
        };
      };
    })
  ];
}
