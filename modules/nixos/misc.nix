{ lib, config, ... }:

{
  options = {
    misc.enable =
      lib.mkEnableOption "miscellaneous";
  };

  config = lib.mkIf config.misc.enable {
    system.stateVersion = "26.11";
    nixpkgs.config.allowUnfree = true;
    nix.settings.experimental-features = [
      "nix-command"
      "flakes"
    ];

    services = {
      printing.enable = true;
    };
    security.rtkit.enable = true;
  };
}
