{ lib, config, ... }:

{
  options = {
    display-gnome.enable =
      lib.mkEnableOption "display-gnome";

    display-xfce.enable =
      lib.mkEnableOption "display-xfce";
  };

  config = lib.mkMerge [
    (lib.mkIf config.display-gnome.enable {
      services.displayManager.gdm.enable = true;
      services.desktopManager.gnome.enable = true;
    })

    (lib.mkIf config.display-xfce.enable {
      services.xserver = {
        enable = true;
        desktopManager.xfce.enable = true;
        displayManager.lightdm.enable = true;
      };
    }) 
  ];
}
