#!/usr/bin/env bash

script_dir=$(dirname -- "${BASH_SOURCE[0]}")

# Sicherheitsüberprüfung
if [[ "$script_dir" == "." ]]; then
	echo
else
	printf "Keine dotfiles gefunden.\nVersuche es in $script_dir nocheinmal."
	exit 1
fi

# NeoVim
read -r -p "Stow NeoVim? (j/N) > " input_nvim
if [[ "$input_nvim" == "j" ]]; then
	stow -t "$HOME" nvim
	printf "Stow Abgeschlossen!\n---\n\n"
else
	printf "Stow Übersprungen.\n---\n\n"
fi

# Hyprland
read -r -p "Stow Hyprland? (j/N) > " input_hypr
if [[ "$input_hypr" == "j" ]]; then
	stow -t "$HOME" hypr
	printf "Stow Abgeschlossen!\n---\n\n"
else
	printf "Stow Übersprungen.\n---\n\n"
fi

# Fastfetch
read -r -p "Stow Fastfetch? (j/N) > " input_fastfetch
if [[ "$input_fastfetch" == "j" ]]; then
	stow -t "$HOME" fastfetch
	printf "Stow Abgeschlossen!\n---\n\n"
else
	printf "Stow Übersprungen.\n---\n\n"
fi

# Kitty Terminal
read -r -p "Stow Kitty? (j/N) > " input_kitty
if [[ "$input_kitty" == "j" ]]; then
	stow -t "$HOME" kitty
	printf "Stow Abgeschlossen!\n---\n\n"
else
	printf "Stow Übersprungen.\n---\n\n"
fi

# Rofi
read -r -p "Stow Rofi? (j/N) > " input_rofi
if [[ "$input_rofi" == "j" ]]; then
	stow -t "$HOME" rofi
	printf "Stow Abgeschlossen!\n---\n\n"
else
	printf "Stow Übersprungen.\n---\n\n"
fi

# Waybar
read -r -p "Stow Waybar? (j/N) > " input_waybar
if [[ "$input_waybar" == "j" ]]; then
	stow -t "$HOME" waybar
	printf "Stow Abgeschlossen!\n---\n\n"
else
	printf "Stow Übersprungen.\n---\n\n"
fi

# .xinitrc
read -r -p "Stow .xinitrc? (j/N) > " input_xinitrc
if [[ "$input_xinitrc" == "j" ]]; then
	stow -t "$HOME" xinitrc
	printf "Stow Abgeschlossen!\n---\n\n"
else
	printf "Stow Übersprungen.\n---\n\n"
fi

# Bash
read -r -p "Stow Bash? (j/N) > " input_bash
if [[ "$input_bash" == "j" ]]; then
	stow -t "$HOME" bash
	printf "Stow Abgeschlossen!\n---\n\n"
else
	printf "Stow Übersprungen.\n---\n\n"
fi

# Autostart Applications
read -r -p "Stow Autostart Applications? (j/N) > " input_autostart
if [[ "$input_autostart" == "j" ]]; then
	stow -t "$HOME" autostart
	printf "Stow Abgeschlossen!\n---\n\n"
else
	printf "Stow Übersprungen.\n---\n\n"
fi

printf "Alles abgeschlossen"
