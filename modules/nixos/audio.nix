{ lib, config, ... }:

{
  options = {
    audio.enable =
      lib.mkEnableOption "audio";
  };

  config = lib.mkIf config.audio.enable {
    services = {
      pulseaudio.enable = false;
      pipewire = {
        enable = true;
        alsa = {
          enable = true;
          support32Bit = true;
        };
        pulse.enable = true;
      };
    };
  };
}
