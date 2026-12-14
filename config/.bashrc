#      __            __
#     / /  ___ ____ / /  ________
#    / _ \/ _ `(_-</ _ \/ __/ __/
# (_)_.__/\_,_/___/_//_/_/  \__/
#
# ~/.bashrc
#
# =============================================

# ===== Colors =====
PS1='[\u@\h \W]\$'

# ===== General aliases =====
alias ls="lsd"
alias ll="ls -a"
alias bwrap-btop="~/.config/hypr/scripts/sandboxes/bwrap-btop.sh"
alias nctrn-clean="~/.config/hypr/scripts/cleanup.sh"
alias errcheck="~/.config/hypr/scripts/checkerrors.sh"
alias reboot="~/.config/hypr/scripts/reboot.sh"
alias poweroff="~/.config/hypr/scripts/poweroff.sh"
alias nctrn-start="~/.config/hypr/scripts/hyprland-start.sh"
alias nctrn-stop="~/.config/hypr/scripts/hyprland-stop.sh"
alias lumine="~/.config/hypr/scripts/lumineV3.sh"
alias r4in="firejail --apparmor unimatrix -a -b -f -s 97"

# ===== General environment ======
export PATH=$PATH:"$HOME/.local/bin/"
export PATH="/usr/lib/ccache/bin/:$PATH"

# ===== Initialize starship =====
eval "$(starship init bash)"

# ===== Set fish interactively =====
if [[ $(ps --no-header --pid=$PPID --format=comm) != "fish" && -z ${BASH_EXECUTION_STRING} ]]; then
	shopt -q login_shell && LOGIN_OPTION='--login' || LOGIN_OPTION=''
	exec fish $LOGIN_OPTION
fi

# ===== Set uwsm  =====
if uwsm check may-start && uwsm select; then
	exec systemd-cat -t uwsm_start uwsm start default
fi
