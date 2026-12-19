{
  module =
    { config, ... }:
    {
      networking.networkmanager.enable = true;

      services = {
        resolved.enable = true;
        cloudflare-warp.enable = true;
      };

      persist.root.dirs = [
        "/etc/NetworkManager/system-connections"
        "/var/lib/cloudflare-warp"
      ];
    };
}
