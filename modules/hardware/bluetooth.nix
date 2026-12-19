{
  module =
    { config, ... }:
    {
      hardware.bluetooth = {
        enable = true;
        powerOnBoot = false;
      };

      services.blueman.enable = true;

      persist.root.dirs = [ "/var/lib/bluetooth" ];
    };
}
