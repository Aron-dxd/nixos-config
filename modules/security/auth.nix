{
  module =
    { ... }:
    {
      services.gnome.gnome-keyring.enable = true;
      security.pam.services = {
        login.enableGnomeKeyring = true;
      };
      services.fprintd.enable = false;

      security = {
        sudo.enable = false;
        run0 = {
          enable = true;
          sudo-shim.enable = true;
          persistentAuth.enable = true;
        };
      };

      security.polkit.enable = true;

      persist.home.dirs = [ ".local/share/keyrings" ];
    };
}
