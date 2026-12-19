{
  hosts = [ "hiroshima" ];

  module =
    {
      config,
      lib,
      inputs,
      pkgs,
      modulesPath,
      ...
    }:
    {
      imports = [
        (modulesPath + "/installer/scan/not-detected.nix")
      ];

      boot.initrd.availableKernelModules = [
        "xhci_pci"
        "nvme"
        "usbhid"
        "usb_storage"
        "sd_mod"
      ];
      boot.initrd.kernelModules = [ ];
      boot.kernelModules = [ "kvm-intel" ];
      boot.extraModulePackages = [ ];
      boot.kernelParams = [ "ucsi_acpi.sink_has_roles=0" ];

      fileSystems."/" = {
        device = "/dev/disk/by-label/nixos";
        fsType = "btrfs";
        options = [
          "subvol=@"
          "compress=zstd:3"
          "noatime"
          "space_cache=v2"
          "ssd"
          "discard=async"
        ];
      };

      fileSystems."/home" = {
        device = "/dev/disk/by-label/nixos";
        fsType = "btrfs";
        options = [
          "subvol=@home"
          "compress=zstd:3"
          "noatime"
          "space_cache=v2"
          "ssd"
          "discard=async"
        ];
        neededForBoot = true;
      };

      fileSystems."/nix" = {
        device = "/dev/disk/by-label/nixos";
        fsType = "btrfs";
        options = [
          "subvol=@nix"
          "compress=zstd:3"
          "noatime"
          "space_cache=v2"
          "ssd"
          "discard=async"
        ];
        neededForBoot = true;
      };

      fileSystems."/persist" = {
        device = "/dev/disk/by-label/nixos";
        fsType = "btrfs";
        options = [
          "subvol=@persist"
          "compress=zstd:3"
          "noatime"
          "space_cache=v2"
          "ssd"
          "discard=async"
        ];
        neededForBoot = true;
      };

      fileSystems."/var/log" = {
        device = "/dev/disk/by-label/nixos";
        fsType = "btrfs";
        options = [
          "subvol=@log"
          "compress=zstd:3"
          "noatime"
          "space_cache=v2"
          "ssd"
          "discard=async"
        ];
        neededForBoot = true;
      };

      fileSystems."/boot" = {
        device = "/dev/disk/by-label/BOOT";
        fsType = "vfat";
        options = [
          "fmask=0077"
          "dmask=0077"
        ];
      };

      swapDevices = [ ];

      nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
      hardware.cpu.intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
    };
}
