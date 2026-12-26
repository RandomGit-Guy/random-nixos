{ ... }:

{
  boot.tmp.cleanOnBoot = true;

  preservation = {
    enable = true;

    preserveAt."/persistent" = {
      directories = [
        "/var/lib/systemd/timers"
        "/var/log"
        "/var/lib/bluetooth"
        "/var/NetworkManager/system-connections"
        "/tmp"

        { directory = "/var/lib/nixos"; inInitrd = true; }
      ];

      files = [
        { file = "/etc/machine-id"; inInitrd = true; }
      ];

      users.randomguy = {
        directories = [
          "Schreibtisch"
          "Vorlagen"
          "Öffentlich"
          "Dokumente"
          "Musik"
          "Bilder"
          "Videos"
          "Projekte"

          "random-nixos"
          "gPodder"

          ".local/share/easyeffects"

          ".config/VSCodium"
        ];

        files = [
          ".bash_history"
        ];
      };
    };
  };
}
