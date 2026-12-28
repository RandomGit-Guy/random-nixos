{ lib, config, ... }:

{
  options = {};

  config = lib.mkMerge [
    {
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

      programs.nix-index-database.comma.enable = true;
    }
  ];
}
