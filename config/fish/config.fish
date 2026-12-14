if status is-interactive

# // ===== General aliases =====
alias ls='lsd'
alias ll='ls -a'
alias bwrap-btop='~/.config/hypr/scripts/sandboxes/bwrap-btop.sh'
alias nclean='~/.config/hypr/scripts/cleanup.sh'
alias errcheck='~/.config/hypr/scripts/checkerrors.sh'
alias reboot='~/.config/hypr/scripts/reboot.sh'
alias poweroff='~/.config/hypr/scripts/poweroff.sh'
alias nctrn-start='~/.config/hypr/scripts/hyprland-start.sh'
alias nctrn-stop='~/.config/hypr/scripts/hyprland-stop.sh'
alias lumine='~/.config/hypr/scripts/lumineV3.sh'
alias r4in='firejail --apparmor unimatrix -a -b -f -s 97'
end

# // ===== STARSHIP INIT =====
starship init fish | source
