{
  lib,
  config,
  pkgs,
  ...
}:

{
  options = { };

  config = lib.mkMerge [
    {
      fonts.packages = with pkgs; [
        lato
        nerd-fonts.fira-code
      ];
    }
  ];
}
