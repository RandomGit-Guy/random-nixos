# Random NixOS

Random NixOS ist mein komplettes NixOS-Setup. Ich kombiniere alles, was ich im Alltag nutze in dieses Repository. Falls ihnen meine NixOS Konfiguration und alles weitere meines Setups interessieren, können sie sich gerne in diesem Repository umschauen.

> [!IMPORTANT] - Wichtiger Hinweis!
> Ich nutze dieses Repository in erster Linie um eine Installation meines Setups auf ein anderes Gerät leichter umsetzen zu können. Daher ist auch der Großteil der Kommentare, README Datein und Commit-Nachrichten kurz gefasst und hauptsächlich in Deutsch gechrieben. Dieses Repository dient dafür, mir und ihnen (bestenfalls) zu helfen. :)


## Setup

### Installation

1. Führen sie eine simple Installation durch.
  * Entweder grafisch oder manuell.
  * Beachten sie bei der manuellen Installation, dass sie ihre Festplatte selbst partitionieren und eine eigene `hardware-configuration.nix` generieren müssen.
  
2. Verschieben sie nach einem erfolgreichen Reboot ihr geklontes Repository in ihr `/home` Verzeichnis.


### Dotfiles

3. Nutzen sie zur Synchronisation ihrer Dotfiles per GNU-Stow das vorgesehene Bash-Script in `~/random-nixos/dotfiles/stow.sh`
    * Beachten sie bitte, dass zu dem jetzigen Standpunkt noch keine Automatische Entfernung der bereits existenten Dotfiles existiert.
    * Sie müssen daher, sollte es die Ausgabe des Scripts sagen, selbst die jeweiligen Dateien oder Ordner in `~/.config` entfernen


### VSCodium

* Ich habe zwar NeoVim installiert als auch konfiguriert, jedoch ist es sehr oft schöner eine interaktive GUI zu haben (Ich spreche aus Erfahrung).

1. Um in VSCodium mit Sprachservern (LS) zu arbeiten, können sie folgende Dinge tun:
   1. Das VSCodium Plugin herunterladen.
   2. Mit `command -v ` den absoluten Pfad des Sprachservers herausfinden.
   3. Diesen Pfad in den Einstellungen des VSCodium Plugins als Sprachserver eingeben.

2. Nord Theme durch das VSCodium Plugin installieren. 
   * Wer mein Setup haben möchte, bekommt mein Setup :)


### Easyeffects

Eine gute Grundlage:
  * Falls die Bilder eine zu geringe Auflösung in der `README.md` haben, schauen sie sich die Original `*.png` Dateien in `~/random-nixos/assets/easyeffects` an.

**Gate:**
![easyeffects-gate](./assets/readme/ee-gate.png)

**Stereo Tools:**
![easyeffects-stereotools](./assets/readme/ee-stereotools.png)

**Loudness:**
![easyeffects-loudness](./assets/readme/ee-loudness.png)

**Limiter:**
![easyeffects-limiter](./assets/readme/ee-limiter.png)
