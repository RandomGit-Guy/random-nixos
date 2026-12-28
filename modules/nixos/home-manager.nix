{ lib, config, ... }:

{
  options = {};

  config = lib.mkMerge [
    {
      home-manager = {
        extraSpecialArgs = { inherit inputs };
        users = {
          "randomguy" = import ../home.nix;
        };
      };
    }
  ];
}
