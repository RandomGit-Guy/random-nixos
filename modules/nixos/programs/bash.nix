{ lib, config, pkgs, ... }:

{
  options.bash.enable =
    lib.mkEnableOption "bash";

  config = lib.mkIf config.bash.enable {
    programs.bash = {
      enable = true;
      shellAliases = {
        "nrsd" = "sudo nixos-rebuild switch --flake ~/random-nixos#default";
        "nrsud" = "sudo nixos-rebuild switch --upgrade --flake ~/random-nixos#default";
        "nrbd" = "sudo nixos-rebuild boot --flake ~/random-nixos#default";
        "nrbud" = "sudo nixos-rebuild boot --upgrade --flake ~/random-nixos#default";

        "nrsl" = "sudo nixos-rebuild switch --flake ~/random-nixos#default";
        "nrsul" = "sudo nixos-rebuild switch --upgrade --flake ~/random-nixos#default";
        "nrbl" = "sudo nixos-rebuild boot --flake ~/random-nixos#default";
        "nrbul" = "sudo nixos-rebuild boot --upgrade --flake ~/random-nixos#default";

        "rd" = "cd /home/randomguy/random-dotfiles";
        "rda" = "cd /home/randomguy/random-dotfiles/assets";
        "rdn" = "cd /home/randomguy/random-dotfiles/nvim/.config/nvim";
        "rdh" = "cd /home/randomguy/random-dotfiles/hypr/.config/hypr";
        "rdf" = "cd /home/randomguy/random-dotfiles/fastfetch/.config/fastfetch";
        "rdk" = "cd /home/randomguy/random-dotfiles/kitty/.config/kitty";
        "rdr" = "cd /home/randomguy/random-dotfiles/rofi/.config/rofi";
        "rdw" = "cd /home/randomguy/random-dotfiles/waybar/.config/waybar";
        "rdq" = "cd /home/randomguy/random-dotfiles/quickshell/.config/quickshell";
        "rdbw" = "cd /home/randomguy/random-dotfiles/bspwm/.config/bspwm";
        "rds" = "cd /home/randomguy/random-dotfiles/sxhkd/.config/sxhkd";
        "rdx" = "cd /home/randomguy/random-dotfiles/xinitrc";
        "rdb" = "cd /home/randomguy/random-dotfiles/bash";

        "rn" = "cd /home/randomguy/random-nixos";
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
  };
}
