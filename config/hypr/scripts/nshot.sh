#!/usr/bin/env bash
set -e

cmds=(
	"notify-send"
	"noctalia"
	"uwsm"
)
for pkg in "${cmds[@]}"; do
	if ! command -v "${pkg}" >/dev/null 2>&1; then

		exit 1
	fi
done

notify-send --urgency=normal "Mode screenshot activated"
uwsm app -- noctalia msg screenshot-region

notify-send --urgency=normal "Exited mode screenshot"
