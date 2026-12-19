{
  module =
    {
      lib,
      config,
      pkgs,
      ...
    }:
    {
      options.prefs = {
        hostname = lib.mkOption {
          type = lib.types.str;
          description = "The active hostname of the system";
        };
        user = lib.mkOption {
          type = lib.types.str;
          description = "Primary user of system";
        };
        systemVersion = lib.mkOption {
          type = lib.types.str;
          description = "State version of system ";
        };
        homeVersion = lib.mkOption {
          type = lib.types.str;
          description = "State version of home-manager";
        };
      };

      config = {
        networking.hostName = config.prefs.hostname;

        time.timeZone = "Asia/Kolkata";
        i18n.defaultLocale = "en_IN.UTF-8";
        console = {
          useXkbConfig = true;
        };

        i18n.supportedLocales = [
          "C.UTF-8/UTF-8"
          "en_US.UTF-8/UTF-8"
          "en_IN/UTF-8"
          "en_SG.UTF-8/UTF-8"
        ];

        i18n.extraLocaleSettings = {
          LC_ADDRESS = "en_IN.UTF-8";
          LC_IDENTIFICATION = "en_IN.UTF-8";
          # metric units
          LC_MEASUREMENT = "en_IN.UTF-8";
          # rupee formatting
          LC_MONETARY = "en_IN.UTF-8";
          LC_NAME = "en_IN.UTF-8";
          # use western number system
          LC_NUMERIC = "en_SG.UTF-8";
          LC_PAPER = "en_IN.UTF-8";
          LC_TELEPHONE = "en_IN.UTF-8";
          # week starting on Monday
          LC_TIME = "en_IN.UTF-8";
        };

        services.xserver = {
          xkb = {
            layout = "us";
            variant = "altgr-intl";
          };
          # Prevent xterm from being installed
          excludePackages = [ pkgs.xterm ];
        };

        # Remove nano on all systems
        programs.nano.enable = lib.mkForce false;

        zramSwap = {
          enable = true;
          algorithm = "zstd";
        };

        system.stateVersion = config.prefs.systemVersion;
      };
    };
}
