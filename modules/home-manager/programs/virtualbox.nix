{ lib, config, pkgs, ... }:

{
  options.virtualbox.enable =
    lib.mkEnableOption "virtualbox";

  config = lib.mkIf config.virtualbox.enable {
    home.packages = with pkgs; [
      virtualbox
    ];
  };
}
