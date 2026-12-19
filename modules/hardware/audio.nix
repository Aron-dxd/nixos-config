{
  module =
    { config, pkgs, ... }:
    {
      # Lets pipewire request realtime scheduling without root
      security.rtkit.enable = true;
      services.pipewire = {
        enable = true;
        alsa.enable = true;
        alsa.support32Bit = true;
        pulse.enable = true;
      };

      environment.systemPackages = with pkgs; [
        pavucontrol
      ];

      persist.home.dirs = [ ".local/state/wireplumber" ];
    };
}
