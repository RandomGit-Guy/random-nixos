{ lib, config, pkgs, ... }:

{
  options = {
    pkgs.enable =
      lib.mkEnableOption "pkgs";
  };

  config = lib.mkIf config.pkgs.enable {
    environment.systemPackages = with pkgs; [
      nodejs
      clang
      clang-tools
      nil
      nixfmt
    ];
  };
}
