{
  lib,
  config,
  pkgs,
  ...
}:

{
  options = {
    easyeffects.enable = lib.mkEnableOption "easyeffects";
  };

  config = lib.mkMerge [
    { }

    (lib.mkIf config.easyeffects.enable {
      services.easyeffects = {
        enable = true;
        preset = {
          input = "input";
          output = "output";
        };

        extraPresets = {
          input = builtins.fromJSON (builtins.readFile ../../../assets/easyeffects/hyperx-solocast-2.json);
          output = builtins.fromJSON (builtins.readFile ../../../assets/easyeffects/razer-blackshark-v2.json);
        };
      };
    })
  ];
}
