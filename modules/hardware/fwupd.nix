{
  module =
    { ... }:
    {
      services.fwupd.enable = true;

      persist.root.dirs = [ "/var/lib/fwupd" ];
    };
}
