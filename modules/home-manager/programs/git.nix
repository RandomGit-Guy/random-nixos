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
      programs.git = {
        enable = true;
        settings.user = {
          name = "RandomGit-Guy";
          email = "raphael.bahr@tutamail.com";
        };
      };
    }
  ];
}
