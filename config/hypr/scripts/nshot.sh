#!/usr/bin/env bash
set -e

cmds=(
	"noctalia"
	"uwsm"
)
for pkg in "${cmds[@]}"; do
	if ! command -v "${pkg}" >/dev/null 2>&1; then
	    echo "${pkg} is not installed, aborting..."
		exit 1
	fi
done
uwsm app -- noctalia msg screenshot-region
