{ lib, config, ... }:

{
  options = { };

  config = lib.mkMerge [
    {
      services = {
        xserver.xkb = {
          layout = "de";
          variant = "";
        };
      };
      console.keyMap = "de";
    }
  ];
}
