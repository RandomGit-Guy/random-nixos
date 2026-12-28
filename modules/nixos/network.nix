{ lib, config, ... }:

{
  options = {
    nwhost-default.enable =
      lib.mkEnableOption "nwhost-default";

    nwhost-laptop.enable =
      lib.mkEnableOption "nwhost-laptop";
  };

  config = lib.mkMerge [
    {
      networking.networkmanager.enable = true;
    }

    (lib.mkIf config.nwhost-default.enable {
      networking = {
        hostName = "default";
      };
    })

    (lib.mkIf config.nwhost-laptop.enable {
      networking = {
        hostName = "laptop";
      };
    })
  ];
}
