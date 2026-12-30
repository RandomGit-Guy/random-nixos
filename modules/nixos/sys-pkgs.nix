{
  lib,
  config,
  pkgs,
  ...
}:

{
  options = {
    sys-pkgs-default.enable = lib.mkEnableOption "sys-pkgs-default";

    sys-pkgs-laptop.enable = lib.mkEnableOption "sys-pkgs-laptop";
  };

  config = lib.mkMerge [
    {
      environment.systemPackages = with pkgs; [
        nodejs
        clang
        clang-tools
        nixd
        nixfmt
        lua-language-server
        stylua
      ];
    }

    (lib.mkIf config.sys-pkgs-default.enable {
      environment.systemPackages = with pkgs; [ ];
    })

    (lib.mkIf config.sys-pkgs-laptop.enable {
      environment.systemPackages = with pkgs; [ ];
    })
  ];
}
