{
  module =
    {
      config,
      inputs,
      lib,
      user,
      ...
    }:
    let
      cfg = config.persist;
    in
    {
      options.persist = {
        root = {
          dirs = lib.mkOption {
            type = lib.types.listOf lib.types.anything;
            default = [ ];
            description = "Directories in root to be persisted";
          };
          files = lib.mkOption {
            type = lib.types.listOf lib.types.anything;
            default = [ ];
            description = "Files in root to be persisted";
          };
        };
        home = {
          dirs = lib.mkOption {
            type = lib.types.listOf lib.types.anything;
            default = [ ];
            description = "Directories in user home to be persisted";
          };
          files = lib.mkOption {
            type = lib.types.listOf lib.types.anything;
            default = [ ];
            description = "Files in user home to be persisted";
          };
        };
      };

      imports = [ inputs.preservation.nixosModules.default ];

      config = {
        preservation = {
          enable = true;
          preserveAt."/persist" = {
            directories = [
              # to persist uids and gids
              {
                directory = "/var/lib/nixos";
                inInitrd = true;
              }
              "/var/lib/systemd"
            ]
            ++ cfg.root.dirs;

            files = [
              # stable machine identity across reboots
              {
                file = "/etc/machine-id";
                inInitrd = true;
              }
            ]
            ++ cfg.root.files;

            users.${user} = {
              directories = [
                "Desktop"
                "Downloads"
                "Documents"
                "Pictures"
                "nixos"
              ]
              ++ cfg.home.dirs;
              files = cfg.home.files;
            };
          };
        };

        # The unit fails since /etc/machine-id is already on
        # /persist, thereby having nothing to commit.
        systemd.services.systemd-machine-id-commit.enable = false;

        # Rollback script for impermanence
        boot.initrd = {
          kernelModules = [ "btrfs" ];
          supportedFilesystems = [ "btrfs" ];
          systemd.services.rollback = {
            description = "Rollback BTRFS root subvolume to empty state";
            wantedBy = [ "initrd.target" ];
            requires = [ "dev-disk-by\\x2dlabel-nixos.device" ];
            after = [ "dev-disk-by\\x2dlabel-nixos.device" ];
            before = [ "sysroot.mount" ];
            unitConfig.DefaultDependencies = "no";
            serviceConfig.Type = "oneshot";
            script = ''
              mkdir -p /mnt-rollback
              mount -t btrfs -o subvol=/ /dev/disk/by-label/nixos /mnt-rollback

              for target in @ @home; do
                if [ -e "/mnt-rollback/$target" ]; then
                  btrfs subvolume list -o "/mnt-rollback/$target" | cut -f9 -d' ' | while read subvolume; do
                    echo "Deleting /$subvolume subvolume..."
                    btrfs subvolume delete "/mnt-rollback/$subvolume"
                  done
                  echo "Deleting /$target subvolume..."
                  btrfs subvolume delete "/mnt-rollback/$target"
                fi
                echo "Restoring blank /$target subvolume..."
                btrfs subvolume snapshot /mnt-rollback/@blank "/mnt-rollback/$target"
              done

              umount /mnt-rollback
            '';
          };
        };
      };
    };
}
