{
  disko.devices.disk.main = {
    type = "disk";
    device = "/dev/sda";

    content = {
      type = "gpt";

      partitions = [
        {
          name = "efi";
          type = "EF00";
          size = "500MiB";

          content = {
            type = "filesystem";
            format = "vfat";
            mountpoint = "/boot";
            mountOptions = [ "umask=0077" ];
          };
        }

        {
          name = "root";
          start = "500MiB";
          end = "-16GiB";

          content = {
            type = "filesystem";
            format = "ext4";
            mountpoint = "/";
          };
        }

        {
          name = "swap";
          start = "-16GiB";
          end = "100%";

          content = {
            type = "swap";
          };
        }
      ];
    };
  };
}
