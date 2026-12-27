{ lib, config, ... }:

{
  options = {
    network-default.enable =
      lib.mkEnableOption "network-default";

    network-laptop.enable =
      lib.mkEnableOption "network-laptop";
  };

  config = lib.mkMerge [
    {
      networking.networkmanager.enable = true;
    }

    (lib.mkIf config.network-default.enable {
      networking = {
        hostName = "default";
      };
    })

    (lib.mkIf config.network-laptop.enable {
      networking = {
        hostName = "laptop";
      };
    })
  ];
}
