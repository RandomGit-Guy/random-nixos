{ lib, config, pkgs, ... }:

{
  options = {
    pkgs.enable =
      lib.mkEnableOption "pkgs";
  };

  config = lib.mkIf config.pkgs.enable {
    environment.systemPackages = with pkgs; [
      wget
      alsa-utils
      stow
      git
      btop

      librewolf
      neovim
      starship
    ];
  };
}
