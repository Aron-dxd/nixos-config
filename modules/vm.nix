{
  module =
    { pkgs, user, ... }:
    {
      virtualisation = {
        libvirtd = {
          enable = true;
          # https://discourse.nixos.org/t/virt-manager-cannot-find-virtiofsd/26752/11
          qemu.vhostUserPackages = with pkgs; [ virtiofsd ];
        };
        # following configuration is used only when building VMs with build-vm
        vmVariant = {
          virtualisation = {
            memorySize = 1024 * 2;
            cores = 2;
          };
        };
      };

      programs.virt-manager.enable = true;

      users.users.${user}.extraGroups = [ "libvirtd" ];

      persist.root.dirs = [ "/var/lib/libvirt" ];
    };
}
