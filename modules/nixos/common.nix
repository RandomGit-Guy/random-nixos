{ ... }:

{
  imports = [
    ./misc.nix
    ./boot.nix
    ./network.nix
    ./locale.nix
    ./user.nix
    ./keyboard.nix
    ./audio.nix
    ./display.nix
    ./pkgs.nix
    ./font.nix
    
    ./programs/common.nix
  ];
}
