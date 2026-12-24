{
  disko.devices.disk.main = {
    type = "disk";
    device = "/dev/sda";

    content = {
      type = "table";
      format = "msdos";

      partitions = [
        {
          name = "root";
          start = "1MiB";
          end = "-8GiB";
          bootable = true;

          content = {
            type = "filesystem";
            format = "ext4";
            mountpoint = "/";
          };
        }

        {
          name = "swap";
          start = "-8GiB";
          end = "100%"

          content = {
            type = "swap";
          };
        }
      ];
    };
  };
}
