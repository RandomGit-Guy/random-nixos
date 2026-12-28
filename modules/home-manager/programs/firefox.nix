{ lib, config, pkgs, inputs, ... }:

{
  options = {};

  config = lib.mkMerge [
    {
      programs.librewolf = {
        enable = true;
        profiles.randomguy = {

          settings = {
            "font.name.sans-serif.x-western" = "Lato";
            "font.name.serif.x-western" = "Lato";
            "font.name.monospace.x-western" = "FiraCode Nerd Font Mono";
            "font.size.variable.x-western" = 16;
          };

          extensions = with inputs.firefox-addons.packages."x86_64-linux"; [
            theme-nord-polar-night
            video-downloadhelper
            ublock-origin
            enhancer-for-youtube 
            darkreader
            sponsorblock
          ];

          bookmarks = {
            force = true;
            settings = [

              # Ordner
              {
                name = "mail";
                toolbar = true;
                bookmarks = [

                  {
                    name = "tuta-mail";
                    url = "https://app.tuta.com/mail";
                  }

                  {
                    name = "proton-mail";
                    url = "https://mail.proton.me";
                  }

                ];
              }

              {
                name = "ai";
                toolbar = true;
                bookmarks = [

                  {
                    name = "duck.ai";
                    url = "https://duck.ai";
                  }

                  {
                    name = "proton-lumo";
                    url = "https://lumo.proton.me";
                  }

                ];
              }

              "seperator"

              # Lesezeichen
              {
                name = "nixpkgs";
                url = "https://search.nixos.org/packages";
              }

              {
                name = "mynixos";
                url = "https://mynixos.com";
              }

            ];
          };

          search = {
            default = "ddg-noai";
            privateDefault = "ddg-noai";
          };

        };
      };
    }
  ];
}
