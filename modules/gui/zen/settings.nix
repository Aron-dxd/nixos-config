{
  module =
    { pkgs, ... }:
    {
      hm.programs.zen-browser.profiles.aron = {
        search = {
          force = true;
          default = "Flashbang";
          privateDefault = "Flashbang";
          engines =
            let
              nixos-logo = pkgs.fetchurl {
                url = "https://brand.nixos.org/logos/nixos-logomark-default-gradient-recommended.svg";
                hash = "sha256-wd9Ual5MC8X9qfVC4WeA9u1gjFfxNNWcrL/bLO7pi1w=";
              };
              flashbang-logo = pkgs.fetchurl {
                url = "https://raw.githubusercontent.com/ph1losof/flashbang/master/src/ui/icon.svg";
                hash = "sha256-3kH4FhDUIu5USxJRN09Y1JMSyNmaKjqc0X1boWQPZSc=";
              };
            in
            {
              "Flashbang" = {
                urls = [
                  {
                    template = "https://flashbang.tech?q={searchTerms}";
                  }
                ];
                icon = flashbang-logo;
              };

              google.metaData.hidden = true;
              bing.metaData.hidden = true;
              ddg.metaData.hidden = true;
              perplexity.metaData.hidden = true;
              wikipedia.metaData.hidden = true;

              "Nix Packages" = {
                urls = [
                  {
                    template = "https://search.nixos.org/packages?type=packages&channel=unstable&query={searchTerms}";
                  }
                ];
                icon = nixos-logo;
                definedAliases = [ "p" ];
              };

              "Nix Options" = {
                urls = [
                  {
                    template = "https://search.nixos.org/options?channel=unstable&query={searchTerms}";
                  }
                ];
                icon = nixos-logo;
                definedAliases = [ "o" ];
              };
            };
        };

        pinsForce = true;
        pins = {
          "Email" = {
            url = "https://mail.google.com/mail/u/1/";
            position = 0;
            isEssential = true;
          };
          "Drive" = {
            url = "https://drive.google.com/drive/u/1";
            position = 1;
            isEssential = true;
          };
          "Calendar" = {
            url = "https://calendar.google.com/calendar/u/1";
            position = 2;
            isEssential = true;
          };
          "Notes" = {
            url = "https://app.notesnook.com";
            position = 3;
            isEssential = true;
          };
          "GitHub" = {
            url = "https://github.com/notifications";
            isEssential = true;
            position = 4;
          };
          "WhatsApp" = {
            url = "https://web.whatsapp.com";
            position = 5;
            isEssential = true;
          };
        };

        spacesForce = true;
        spaces."Home" = {
          position = 100;
          pins."AI" = {
            position = 20;
            folderIcon = "chrome://browser/skin/zen-icons/selectable/chat.svg";
            isFolderCollapsed = false;
            pins = {
              "Claude" = {
                url = "https://claude.ai/chat";
                position = 21;
                editedTitle = true;
              };
              "Gemini" = {
                url = "https://gemini.google.com/app";
                position = 22;
                editedTitle = true;
              };
            };
          };
        };

        extensionButtons = {
          "nav-bar" = [
            "uBlock0@raymondhill.net"
            "keepassxc-browser@keepassxc.org"
          ];
        };
      };
    };
}
