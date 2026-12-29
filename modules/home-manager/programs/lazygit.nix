{ lib, ... }:

{
  options = { };

  config = lib.mkMerge [
    {
      programs.lazygit = {
        enable = true;

        settings.gui.theme = {
          activeBorderColor = [
            "#88c0d0"
            "bold"
          ];
          inactiveBorderColor = [ "#4c566a" ];
          searchingActiveBorderColor = [
            "#88c0d0"
            "bold"
          ];
        };
      };
    }
  ];
}
