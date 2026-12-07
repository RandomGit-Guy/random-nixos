{ lib, config, ... }:

{
  options = {
    keyboard.enable =
      lib.mkEnableOption "keyboard";
  };

  config = lib.mkIf config.keyboard.enable {
    services = {
      xserver.xkb = {
        layout = "de";
        variant = "";
      };
    };
    console.keyMap = "de";
  };
}
