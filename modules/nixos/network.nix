{ lib, config, ... }:

{
  options = {
    network.enable =
      lib.mkEnableOption "network";
  };

  config = lib.mkIf config.network.enable {
    networking = {
      hostName = "randomguy";
      networkmanager.enable = true;
    };
  };
}
