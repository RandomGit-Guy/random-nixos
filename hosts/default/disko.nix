{ ... }:

{
  fileSystems = {
    "/nix".neededForBoot = true;
    "/persistent".neededForBoot = true;
  };

  disko.devices = {
    nodev = {
      "/" = {
        fsType = "tmpfs";
        mountOptions = [
          "size=25%"
          "mode=755"
        ];
      };
    };

    disk.main = {
      device = "/dev/disk/by-id/ata-SPCC_Solid_State_Disk_WW000000000000001075";
      type = "disk";

      content = {
        type = "gpt";

        partitions = {

          # Boot Partition
          boot = {
            priority = 1;
            label = "boot-part";
            size = "1M";
            type = "EF02";
          };

          # EFI Partition
          efi = {
            priority = 2;
            label = "efi-part";
            size = "1G";
            type = "EF00";
            content = {
              type = "filesystem";
              format = "vfat";
              mountpoint = "/boot";
            };
          };

          # Swap Partition
          swap = {
            priority = 3;
            label = "swap-part";
            size = "8G";
            content = {
              type = "swap";
              resumeDevice = true;
            };
          };

          # Root Partition
          root = {
            priority = 4;
            label = "root-part";
            size = "100%";
            content = {
              type = "btrfs";
              extraArgs = [ "-f" ];
              subvolumes = {
                "/persistent" = {
                  mountpoint = "/persistent";
                  mountOptions = [
                    "subvol=persistent"
                    "noatime"
                  ];
                };

                "/nix" = {
                  mountpoint = "/nix";
                  mountOptions = [
                    "subvol=nix"
                    "noatime"
                  ];
                };
              };
            };
          };
        };
      };
    };
  };
}
