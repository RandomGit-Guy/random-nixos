# ~/.bashrc

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

# Exports
export EDITOR=nvim
export SUDO_EDITOR=nvim
export VISUAL=nvim

export QT_QPA_PLATFORMTHEME=qt6ct

# Start-Commands
amixer -c 1 sset 'Auto-Mute Mode' Disabled
amixer -c 1 sset 'Front' unmute

clear

# Aliases
alias ls='ls --color=auto'
alias grep='grep --color=auto'

# Command
eval "$(starship init bash)"
PS1='[\u@\h \W]\$ '

# Created by `pipx` on 2026-11-15 10:55:25
export PATH="$PATH:/home/randomguy/.local/bin"

# Added by LM Studio CLI (lms)
export PATH="$PATH:/home/randomguy/.lmstudio/bin"
# End of LM Studio CLI section

