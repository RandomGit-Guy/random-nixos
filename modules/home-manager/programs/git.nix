{ lib, config, pkgs, ... }:

{
  options.git.enable =
    lib.mkEnableOption "git";

  config = lib.mkIf config.git.enable {
    programs.git = {
      enable = true;
      settings.user = {
        name  = "RandomGit-Guy";
        email = "raphael.bahr@tutamail.com";
      };
    };
  };
}
