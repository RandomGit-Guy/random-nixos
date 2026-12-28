{
  lib,
  config,
  pkgs,
  ...
}:

{
  options = { };

  config = lib.mkMerge [
    {
      programs.bash = {
        enable = true;
        shellAliases = {
          "nrsd" = "sudo nixos-rebuild switch --flake ~/random-nixos#default";
          "nrbd" = "sudo nixos-rebuild boot --flake ~/random-nixos#default";

          "nrsl" = "sudo nixos-rebuild switch --flake ~/random-nixos#laptop";
          "nrbl" = "sudo nixos-rebuild boot --flake ~/random-nixos#laptop";

          "nfu" = "nix flake update";

          "rd" = "cd /home/randomguy/random-nixos/dotfiles";
          "rdn" = "cd /home/randomguy/random-nixos/dotfiles/nvim/.config/nvim";
          "rdh" = "cd /home/randomguy/random-nixos/dotfiles/hypr/.config/hypr";
          "rdf" = "cd /home/randomguy/random-nixos/dotfiles/fastfetch/.config/fastfetch";
          "rdk" = "cd /home/randomguy/random-nixos/dotfiles/kitty/.config/kitty";
          "rdr" = "cd /home/randomguy/random-nixos/dotfiles/rofi/.config/rofi";
          "rdw" = "cd /home/randomguy/random-nixos/dotfiles/waybar/.config/waybar";
          "rdx" = "cd /home/randomguy/random-nixos/dotfiles/xinitrc";
          "rdb" = "cd /home/randomguy/random-nixos/dotfiles/bash";

          "rn" = "cd /home/randomguy/random-nixos";
          "rna" = "cd /home/randomguy/random-nixos/assets";
          "rnh" = "cd /home/randomguy/random-nixos/hosts";
          "rnhd" = "cd /home/randomguy/random-nixos/hosts/default";
          "rnhl" = "cd /home/randomguy/random-nixos/hosts/laptop";
          "rnm" = "cd /home/randomguy/random-nixos/modules";
          "rnmn" = "cd /home/randomguy/random-nixos/modules/nixos";
          "rnmnp" = "cd /home/randomguy/random-nixos/modules/nixos/programs";
          "rnmh" = "cd /home/randomguy/random-nixos/modules/home-manager";
          "rnmhp" = "cd /home/randomguy/random-nixos/modules/home-manager/programs";

          "ff" = "fastfetch";
          "lg" = "lazygit";
        };
      };
    }
  ];
}
