{ lib, config, pkgs, ... }:

{
  options.cd.enable =
    lib.mkEnableOption "cd";

  config = lib.mkIf config.cd.enable {
    home.packages = with pkgs; [ 
      abcde
      flac
      gpodder
    ];
  };
}
