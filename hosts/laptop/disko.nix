{ ... }:

{
  fileSystems = {
    "/nix".neededForBoot = true;
    "/persistent".neededForBoot = true;
  };

  disko.devices = {
    nodev."/" = {
      fsType = "tmpfs";
      mountOptions = [
        "size=25%"
        "mode=755"
      ];
    };

    disk.main = {
      device = "/dev/sda"; # besser: /dev/disk/by-id/...
      type = "disk";
      content = {
        type = "table";
        format = "msdos";
        partitions = {

          # Swap Partition
          swap = {
            part-type = "primary";
            fs-type = "linux-swap";
            start = "1M";
            end = "5G";

            content = {
              type = "swap";
              resumeDevice = true;
            };
          };

          # Root Partition
          root = {
            part-type = "primary";
            fs-type = "btrfs";
            bootable = true;
            start = "5G";
            end = "100%";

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
