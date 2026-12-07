{ lib, config, ... }:

{
  options = {
    display.enable =
      lib.mkEnableOption "display";
  };

  config = lib.mkIf config.display.enable {
    services = {
      displayManager.gdm.enable = true;
      desktopManager.gnome.enable = true;
    };
  };
}
