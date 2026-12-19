{
  module =
    { pkgs, ... }:
    {
      # install system wide so polkitd can see keepassxc policy
      environment.systemPackages = [ pkgs.keepassxc ];

      hm.programs.keepassxc = {
        enable = true;
        package = pkgs.keepassxc;
        settings = {
          GUI = {
            ShowTrayIcon = true;
            MinimizeOnStartup = true;
            MinimizeOnClose = true;
            ColorPasswords = true;
            CheckForUpdates = false;
          };

          Security = {
            ClearSearch = true;
            IconDownloadFallback = true;
            EnablePolkit = true;
          };

          Browser = {
            Enabled = true;
            # Home-manager installs native manifest
            UpdateBinaryPath = false;
            Browser_AllowLocalhostWithPasskeys = false;
          };
        };
      };

      persist.home.dirs = [
        ".config/keepassxc"
        ".local/state/keepassxc"
      ];
    };
}
