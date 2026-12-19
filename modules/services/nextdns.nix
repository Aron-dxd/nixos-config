{
  module =
    { config, ... }:
    let
      nextdnsId = config.sops.placeholder."nextdns-id";
    in
    {
      sops.secrets."nextdns-id" = { };

      sops.templates."nextdns.conf" = {
        owner = "systemd-resolve";
        mode = "0400";
        # restart systemd-resolved if template has changed
        restartUnits = [ "systemd-resolved.service" ];
        content = ''
          [Resolve]
          DNS=45.90.28.0#hiroshima-${nextdnsId}.dns.nextdns.io
          DNS=2a07:a8c0::#hiroshima-${nextdnsId}.dns.nextdns.io
          DNS=45.90.30.0#hiroshima-${nextdnsId}.dns.nextdns.io
          DNS=2a07:a8c1::#hiroshima-${nextdnsId}.dns.nextdns.io
          DNSOverTLS=yes
          Domains=~.
        '';
      };

      networking.networkmanager.dns = "systemd-resolved";
      services.resolved.enable = true;

      environment.etc."systemd/resolved.conf.d/nextdns.conf".source =
        config.sops.templates."nextdns.conf".path;

      # systemd-resolved starts earlier, prevent that
      systemd.services.systemd-resolved = {
        after = [ "sops-install-secrets.service" ];
        wants = [ "sops-install-secrets.service" ];
      };
    };
}
