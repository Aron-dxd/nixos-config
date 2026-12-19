{
  module =
    { ... }:
    let
      mkLockedAttrs = builtins.mapAttrs (
        _: value: {
          Value = value;
          Status = "locked";
        }
      );

      mkPluginUrl = id: "https://addons.mozilla.org/firefox/downloads/latest/${id}/latest.xpi";

      mkExtensionEntry =
        {
          id,
          pinned ? false,
        }:
        let
          base = {
            install_url = mkPluginUrl id;
            installation_mode = "force_installed";
          };
        in
        if pinned then base // { default_area = "navbar"; } else base;

      mkExtensionSettings = builtins.mapAttrs (
        _: entry: if builtins.isAttrs entry then entry else mkExtensionEntry { id = entry; }
      );
    in
    {
      hm.programs.zen-browser.policies = {
        ExtensionSettings = mkExtensionSettings {
          "@searchengineadremover" = "searchengineadremover";
          "jid1-BoFifL9Vbdl2zQ@jetpack" = "decentraleyes";
          "uBlock0@raymondhill.net" = mkExtensionEntry {
            id = "ublock-origin";
            pinned = true;
          };
          "sponsorBlocker@ajay.app" = "sponsorblock";
          "keepassxc-browser@keepassxc.org" = "keepassxc-browser";
          "addon@darkreader.org" = "dark-reader";
          "{4590d8b8-3569-46e3-a571-cabfbaeab2c1}" = "no-youtube-shorts";
          "{74145f27-f039-47ce-a470-a662b129930a}" = "clearurls";
          "{762f9885-5a13-4abd-9c77-433dcd38b8fd}" = "return-youtube-dislikes";
          "{85860b32-02a8-431a-b2b1-40fbd64c9c69}" = "github-file-icons";
          "{a4c4eda4-fb84-4a84-b4a1-f7c1cbf2a1ad}" = "refined-github-";
        };

        HttpAllowlist = [
          "http://localhost"
          "http://127.0.0.1"
        ];

        Permissions = {
          Autoplay = {
            Default = "block-audio-video";
            Allow = [
              "https://www.youtube.com"
            ];
            Locked = false;
          };
          Camera = {
            Allow = [
              "https://teams.cloud.microsoft"
              "https://meet.google.com"
              "https://teams.microsoft.com"
              "https://web.whatsapp.com"
            ];
            BlockNewRequests = true;
            Locked = false;
          };
          Location = {
            Allow = [
              "https://www.openstreetmap.org"
            ];
            BlockNewRequests = true;
            Locked = false;
          };
          Microphone = {
            Allow = [
              "https://teams.cloud.microsoft"
              "https://meet.google.com"
              "https://teams.microsoft.com"
              "https://web.whatsapp.com"
            ];
            BlockNewRequests = true;
            Locked = false;
          };
          Notifications = {
            Allow = [
              "https://web.whatsapp.com"
            ];
            BlockNewRequests = true;
            Locked = false;
          };
        };

        Preferences = mkLockedAttrs {
          "browser.ctrlTab.sortByRecentlyUsed" = true;
          "network.IDN_show_punycode" = true;
          "privacy.globalprivacycontrol.enabled" = true;
          "security.tls.version.enable-deprecated" = false;
        };

        AIControls = {
          Default = {
            Value = "blocked";
            Locked = true;
          };
        };
        AutofillAddressEnabled = false;
        AutofillCreditCardEnabled = false;
        Certificates = {
          ImportEnterpriseRoots = true;
        };
        DisableAppUpdate = true;
        DisableFeedbackCommands = true;
        DisableFirefoxStudies = true;
        DisablePocket = true;
        DisableTelemetry = true;
        DNSOverHTTPS = {
          Enabled = false;
          Locked = false;
        };
        DontCheckDefaultBrowser = true;
        EnableTrackingProtection = {
          Value = true;
          Locked = false;
          Cryptomining = true;
          Fingerprinting = true;
        };
        HttpsOnlyMode = "force_enabled";
        IPProtectionAvailable = false;
        NoDefaultBookmarks = true;
        OfferToSaveLogins = false;
        OverrideFirstRunPage = "";
        PasswordManagerEnabled = false;
        PictureInPicture = {
          Enabled = true;
        };
        PostQuantumKeyAgreementEnabled = true;
        PromptForDownloadLocation = true;
        SanitizeOnShutdown = {
          FormData = true;
          Cache = true;
        };
        SkipTermsOfUse = true;
        UserMessaging = {
          ExtensionRecommendations = false;
          FeatureRecommendations = false;
          FirefoxLabs = false;
          MoreFromMozilla = false;
          SkipOnboarding = true;
          UrlbarInterventions = false;
        };
        VisualSearchEnabled = false;
      };
    };
}
