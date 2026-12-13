{ lib, config, pkgs, ... }:

{
  options.abcde.enable =
    lib.mkEnableOption "abcde";

  config = lib.mkIf config.abcde.enable {
    home.packages = with pkgs; [ 
      abcde
      flac
    ];
  };
}
