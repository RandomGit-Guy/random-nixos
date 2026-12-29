{
  lib,
  config,
  pkgs,
  inputs,
  ...
}:

{
  options = { };

  config = lib.mkMerge [
    {
      programs.librewolf = {
        enable = true;
        configPath = ".librewolf";
        profiles.randomguy = {
          isDefault = true;
          path = "randomguy";

          settings = {
            "intl.locale.requested" = "de";
            "intl.accept_languages" = "de-DE, de, en-US, en";
            "spellchecker.dictionary" = "de_DE";
            "layout.spellcheckDefault" = 2;
            "browser.language" = "de";

            "font.name.sans-serif.x-western" = "Lato";
            "font.name.serif.x-western" = "Lato";
            "font.name.monospace.x-western" = "FiraCode Nerd Font Mono";
            "font.size.variable.x-western" = 16;

            "sidebar.revamp" = true;
            "sidebar.verticalTabs" = true;

            "extensions.autoDisableScopes" = 0;

            "browser.startup.page" = 3;
            "browser.sessionstore.resume_from_crash" = true;
          };

          extensions.packages = with inputs.firefox-addons.packages."x86_64-linux"; [
            ublock-origin
            youtube-shorts-block
            sponsorblock
          ];

          bookmarks = {
            force = true;
            settings = [
              {
                name = "bookmarks-toolbar";
                toolbar = true;
                bookmarks = [
                  {
                    name = "mail";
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

                  {
                    name = "nix";
                    bookmarks = [
                      {
                        name = "nixpkgs";
                        url = "https://search.nixos.org/packages";
                      }
                      {
                        name = "mynixos";
                        url = "https://mynixos.com";
                      }
                      {
                        name = "vimjoyer";
                        url = "https://vimjoyer.com";
                      }
                      {
                        name = "noogle";
                        url = "https://noogle.dev";
                      }
                    ];
                  }

                  {
                    name = "everyeq";
                    url = "https://www.autoeq.app/";
                  }
                ];
              }
            ];
          };
        };
      };
    }
  ];
}
