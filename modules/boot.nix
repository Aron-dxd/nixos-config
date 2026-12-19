{
  module =
    { pkgs, inputs, ... }:
    {
      # Bootloader
      boot = {
        loader = {
          efi = {
            canTouchEfiVariables = true;
            efiSysMountPoint = "/boot";
          };
          systemd-boot = {
            enable = true;
            configurationLimit = 15;
          };
        };

        # Extra kernel stuff
        kernelPackages = pkgs.linuxPackages_latest;
        kernelParams = [ "nvidia-drm.modeset=1" ];
        kernelModules = [ "tcp_bbr" ];
        kernel.sysctl = {
          "net.ipv4.tcp_congestion_control" = "bbr";
          "net.core.default_qdisc" = "cake";
        };
      };
    };
}
