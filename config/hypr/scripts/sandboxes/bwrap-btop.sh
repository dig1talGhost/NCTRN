#!/usr/bin/env bash

# // ===== bwrap-btop.sh =====

exec bwrap \
	--ro-bind /usr /usr \
	--ro-bind /bin /bin \
	--ro-bind /lib /lib \
	--ro-bind /lib64 /lib64 \
	--proc /proc \
	--dir /run \
	--dir "$HOME" \
	--dir "$HOME/.config" \
	--bind "$HOME" "$HOME" \
	/usr/bin/btop
