{ ... }:

{
  boot.tmp.cleanOnBoot = true;

  preservation = {
    enable = true;

    preserveAt."/persistent" = {
      directories = [
        "/var/lib/systemd"
        "/var/log"
        "/var/lib/bluetooth"
        "/etc/NetworkManager/system-connections"
        "/var/lib/NetworkManager"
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
          ".config/librewolf"
          ".config/mozilla"
        ];

        files = [
          ".bash_history"
        ];
      };
    };
  };
}
