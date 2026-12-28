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
      users = {
        users."randomguy" = {
          isNormalUser = true;
          description = "Random Guy";
          extraGroups = [
            "networkmanager"
            "wheel"
            "vboxusers"
          ];
          shell = pkgs.bash;
        };
      };
    }
  ];
}
