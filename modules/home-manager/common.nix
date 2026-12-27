{ ... }:

{
  imports = [
    ./home-pkgs.nix
    ./dotfiles.nix
    
    ./programs/common.nix
  ];
}