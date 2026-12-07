{ lib, config, ... }:

{
  options = {
    home-manager.enable =
      lib.mkEnableOption "home-manager";
  };

  config = lib.mkIf config.home-manager.enable {
    home-manager = {
      extraSpecialArgs = { inherit inputs };
      users = {
        "randomguy" = import ../home.nix;
      };
    };
  };
}
