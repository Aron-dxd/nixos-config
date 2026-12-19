{
  module =
    { inputs, pkgs, ... }:
    {
      hm.imports = [ inputs.zen-browser.homeModules.default ];

      hm.programs.zen-browser = {
        enable = true;
        languagePacks = [ "en-US" ];
        setAsDefaultBrowser = true;
        nativeMessagingHosts = [ pkgs.keepassxc ];

        profiles.aron = {
          isDefault = true;
          settings = {
            "privacy.clearOnShutdown_v2.cookiesAndStorage" = false;
            "browser.startup.page" = 3;
            "zen.view.compact.hide-tabbar" = true;
            "zen.view.compact.hide-toolbar" = true;
            "zen.view.compact.enable-at-startup" = true;
            "zen.view.use-single-toolbar" = false;
            "zen.view.window.scheme" = 0;
            "zen.workspaces.continue-where-left-off" = true;
            "zen.workspaces.indicator-name-center" = true;
            "zen.workspaces.show-workspace-indicator" = true;
            "browser.tabs.warnOnClose" = false;
	    "zen.pinned-tab-manager.restore-pinned-tabs-to-pinned-url" = true;
          };
          presets = {
            betterfox.enable = true;
            arkenfox.enable = false;
          };
        };
      };
    };
}
