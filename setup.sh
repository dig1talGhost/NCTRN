#!/usr/bin/env bash
set -e

# Colors
BLUE='\033[0;34m'
GREEN='\033[0;32m'
NC='\033[0m'

# Logger (helper functions)
function logger_info() {
	echo -e "${BLUE}[INFO]${NC} $1" >&2
}
function logger_success() {
	echo -e "${GREEN}[SUCCESS]${NC} $1" >&2
}

# Main Variables
PROJECT_ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
CONFIG_DIR="$HOME/.config"
NCTRN_CONFIG="$CONFIG_DIR/NCTRN"
GREETD_CONF_DIR="/etc/greetd"

logger_info "Checking configurations directories..."
mkdir -p "$CONFIG_DIR" "$NCTRN_CONFIG"

if [[ ! -d "${GREETD_CONF_DIR}" ]]; then
	sudo mkdir -p "${GREETD_CONF_DIR}"
fi

logger_info "Configuring greetd..."

if [[ -d "$PROJECT_ROOT/config/noctalia/greetd/" ]]; then
	sudo cp -a "$PROJECT_ROOT/config/noctalia/greetd/." "${GREETD_CONF_DIR}/"
	sudo chown -R root:root "${GREETD_CONF_DIR}"
	sudo chmod 755 "${GREETD_CONF_DIR}"
	sudo chmod 644 "${GREETD_CONF_DIR}/config.toml"

	logger_info "Enabling greetd.service..."
	sudo systemctl enable greetd.service
fi

logger_info "Copying files..."

if [[ -d "$PROJECT_ROOT/assets" ]]; then
	cp -a "$PROJECT_ROOT/assets/." "$NCTRN_CONFIG/"
fi
if [[ -d "$PROJECT_ROOT/wallpaper" ]]; then
	cp -a "$PROJECT_ROOT/wallpaper/" "$NCTRN_CONFIG/"
fi

cp -a "$PROJECT_ROOT/config/.bashrc" "$HOME/.bashrc"
cp -a "$PROJECT_ROOT/config/gtk/.Xresources" "$HOME/.Xresources"
cp -a "$PROJECT_ROOT/config/gtk/gtk-3.0" "$CONFIG_DIR/"
cp -a "$PROJECT_ROOT/config/gtk/gtk-4.0" "$CONFIG_DIR/"
cp -a "$PROJECT_ROOT/config/starship/starship.toml" "$CONFIG_DIR/"

while IFS= read -r -d '' config_dir; do
	cp -a "$config_dir" "$CONFIG_DIR/"
done < <(find "$PROJECT_ROOT/config" -mindepth 1 -maxdepth 1 -type d \
	! -name gtk ! -name starship -print0)

logger_success "Configuration files copied to their target locations"
