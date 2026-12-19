{
  module =
    {
      pkgs,
      lib,
      user,
      ...
    }:
    let
      # generate qt5 and qt6 conf files using noctalia's color scheme
      mkQtctConf =
        {
          colorsPath,
          isQt6 ? true,
        }:
        lib.generators.toINI { } {
          Appearance = {
            color_scheme_path = colorsPath;
            custom_palette = true;
            icon_theme = "Papirus-Dark";
            standard_dialogs = "xdgdesktopportal";
            style = "Fusion";
          };
          Fonts =
            if isQt6 then
              {
                fixed = ''"Monospace,10,-1,5,400,0,0,0,0,0,0,0,0,0,0,1"'';
                general = ''"Sans Serif,10,-1,5,400,0,0,0,0,0,0,0,0,0,0,1"'';
              }
            else
              {
                fixed = ''"Monospace,10,-1,5,50,0,0,0,0,0"'';
                general = ''"Sans Serif,10,-1,5,50,0,0,0,0,0"'';
              };
        };
    in
    {
      hm = {
        home.pointerCursor = {
          enable = true;
          package = pkgs.bibata-cursors;
          name = "Bibata-Modern-Classic";
          size = 24;
          gtk.enable = true;
          x11.enable = true;
        };

        gtk = {
          enable = true;
          iconTheme = {
            package = pkgs.papirus-icon-theme;
            name = "Papirus-Dark";
          };
          theme = {
            package = pkgs.adw-gtk3;
            name = "adw-gtk3-dark";
          };
          gtk4.theme = null;
        };

        xdg.configFile = {
          "qt6ct/qt6ct.conf".text = mkQtctConf {
            colorsPath = "/home/${user}/.config/qt6ct/colors/noctalia.conf";
            isQt6 = true;
          };
          "qt5ct/qt5ct.conf".text = mkQtctConf {
            colorsPath = "/home/${user}/.config/qt5ct/colors/noctalia.conf";
            isQt6 = false;
          };
        };

        # Noctalia syncs the color scheme
        dconf.settings = {
          "org/gnome/desktop/interface" = {
            gtk-enable-primary-paste = false;
          };
        };
      };

      qt.enable = true;

      environment.systemPackages = [
        pkgs.bibata-cursors
        pkgs.papirus-icon-theme
        pkgs.adw-gtk3
        pkgs.kdePackages.qt6ct
        pkgs.kdePackages.qtwayland
        pkgs.libsForQt5.qt5ct
        pkgs.libsForQt5.qtwayland
      ];

      programs.dconf.enable = true;

      environment.sessionVariables = {
        XCURSOR_THEME = "Bibata-Modern-Classic";
        XCURSOR_SIZE = "24";
        QT_QPA_PLATFORMTHEME = "qt6ct";
        NIXOS_OZONE_WL = "1";
      };

      xdg.portal = {
        enable = true;
        extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
        config.common."org.freedesktop.impl.portal.Settings" = [ "gtk" ];
      };
    };
}
