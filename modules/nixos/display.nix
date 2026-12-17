{ lib, config, pkgs, ... }:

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

      environment.gnome.excludePackages = with pkgs; [
        epiphany
        gnome-maps
        gnome-weather
        snapshot
        gnome-contacts
        gnome-tour
        gnome-system-monitor
        gnome-connections
        gnome-text-editor
        seahorse
        nautilus
      ];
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
