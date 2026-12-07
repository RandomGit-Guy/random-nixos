{ lib, config, pkgs, ... }:

{
  options = {
    font.enable =
      lib.mkEnableOption "font";
  };

  config = lib.mkIf config.font.enable {
    fonts.packages = with pkgs; [
      lato
      nerd-fonts.fira-code
    ];
  };
}
