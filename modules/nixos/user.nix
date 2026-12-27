{ lib, config, pkgs, ... }:

{
  options = {
    user.enable =
      lib.mkEnableOption "user";
  };

  config = lib.mkIf config.user.enable {
    users = {
      users."randomguy" = {
        isNormalUser = true;
        description = "Random Guy";
        extraGroups = [ "networkmanager" "wheel" "vboxusers" ];
        shell = pkgs.bash;
      };
    };
  };
}
