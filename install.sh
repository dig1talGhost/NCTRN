#!/usr/bin/env bash
set -e

# Colors
BLUE='\033[0;34m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

# Logger (helper function)
function logger_info() {
	echo -e "${BLUE}[INFO]${NC} $1" >&2
}
function logger_success() {
	echo -e "${GREEN}[SUCCESS]${NC} $1" >&2
}
function logger_warn() {
	echo -e "${YELLOW}[WARN]${NC} $1" >&2
}
function logger_error() {
	echo -e "${RED}[ERR]${NC} $1" >&2
}

# Basic Prompt (helper function)
function confirm() {
	local answer

	if [[ ! -r /dev/tty ]]; then
		logger_error "Package confirmation requires an interactive terminal."
		return 1
	fi
	if ! read -r -p "$1 [Yy/Nn]: " answer </dev/tty; then
		logger_error "Could not read package confirmation from the terminal."
		return 1
	fi
	[[ "$answer" == "y" || "$answer" == "Y" || "$answer" == "yes" || "$answer" == "YES" ]]
}

function greeter() {
	if [[ -t 1 ]]; then
		clear
	fi

	echo ""
	echo -e "${BLUE}"
	echo -e ":::::::::::::::::::::::::::::::::::::"
	echo -e ":::::::::: NCTRN Installer ::::::::::"
	echo -e ":::::::::::::::::::::::::::::::::::::"
	echo -e "${NC}"
}

function detect_os() {
	local os
	os=$(uname -s | tr '[:upper:]' '[:lower:]')
	case $os in
	linux)
		echo "linux"
		;;
	*)
		logger_error "Unsupported OS: $os"
		logger_error "This installer currently supports Linux only"
		exit 1
		;;
	esac
}

function detect_arch() {
	local arch
	arch=$(uname -m)
	case $arch in
	x86_64)
		echo "amd64"
		;;
	aarch64 | arm64)
		echo "arm64"
		;;
	*)
		logger_error "Unsupported architecture: $arch"
		logger_error "Supported architecture: x86_64 (amd64), aarch64 (arm64)"
		exit 1
		;;
	esac
}

function pacman_config() {
	if [[ ! -f "/etc/pacman.conf" ]]; then
		logger_warn "/etc/pacman.conf : No such file or directory, skipping..."
		return
	fi

	logger_info "Configuring pacman..."
	sleep 1

	if grep -Fq "#ParallelDownloads" /etc/pacman.conf; then
		sudo sed -i 's/^#ParallelDownloads/ParallelDownloads/' /etc/pacman.conf
		logger_info "ParallelDownloads activated!"
		sleep 0.5
	else
		logger_info "ParallelDownloads is already enabled"
		sleep 0.5
	fi

	if grep -Fxq "#Color" /etc/pacman.conf; then
		sudo sed -i 's/^#Color/Color/' /etc/pacman.conf
		logger_info "Colors activated!"
		sleep 0.5
	else
		logger_info "Colors are already enabled"
		sleep 0.5
	fi

	if grep -Fxq "#VerbosePkgLists" /etc/pacman.conf; then
		sudo sed -i 's/^#VerbosePkgLists/VerbosePkgLists/' /etc/pacman.conf
		logger_info "VerbosePkgLists activated!"
		sleep 0.5
	else
		logger_info "VerbosePkgLists is already enabled"
		sleep 0.5
	fi

	if grep -Fxq "ILoveCandy" /etc/pacman.conf; then
		logger_info "I love candy is already enabled"
		return
	else
		sudo sed -i '/^ParallelDownloads = .*/a ILoveCandy' /etc/pacman.conf
		logger_info "I love candy activated!"
		sleep 0.5
	fi
}

function select_aur_helper() {
	local choice
	local helper_dir

	if command -v paru >/dev/null 2>&1; then
		AUR_HELPER="paru"
		logger_info "Using installed AUR helper: paru"
		return
	elif command -v yay >/dev/null 2>&1; then
		AUR_HELPER="yay"
		logger_info "Using installed AUR helper: yay"
		return
	fi

	if [[ ! -r /dev/tty ]]; then
		logger_error "Selecting an AUR helper requires an interactive terminal."
		exit 1
	fi

	echo "No supported AUR helper is installed."
	while true; do
		if ! read -r -p "Which helper would you like to install (paru/yay)? " choice </dev/tty; then
			logger_error "Could not read the AUR helper choice from the terminal."
			exit 1
		fi
		case "$choice" in
		paru | yay)
			AUR_HELPER="$choice"
			break
			;;
		*)
			logger_warn "Please enter paru or yay."
			;;
		esac
	done

	logger_info "Installing prerequisites for $AUR_HELPER..."
	sudo pacman -S --needed base-devel git

	mkdir -p "$HOME/.cache"
	helper_dir="$HOME/.cache/$AUR_HELPER"

	if [[ -d "$helper_dir/.git" ]]; then
		git -C "$helper_dir" pull --ff-only
	elif [[ -e "$helper_dir" ]]; then
		logger_error "$helper_dir exists but is not a git checkout"
		exit 1
	else
		git clone "https://aur.archlinux.org/${AUR_HELPER}.git" "$helper_dir"
	fi

	(
		cd "$helper_dir"
		makepkg -si --noconfirm
	)

	if ! command -v "$AUR_HELPER" >/dev/null 2>&1; then
		logger_error "Failed to install $AUR_HELPER"
		exit 1
	fi
	logger_success "Installed AUR helper: $AUR_HELPER"
}

function install_packages() {
	local package
	local -a missing_packages=()

	while IFS= read -r package || [[ -n "$package" ]]; do
		[[ -z "$package" || "$package" == \\#* ]] && continue

		if ! pacman -Q "$package" >/dev/null 2>&1; then
			missing_packages+=("$package")
		fi
	done <"$PROJECT_ROOT/packages.txt"

	if [[ ${#missing_packages[@]} -eq 0 ]]; then
		logger_success "All listed packages are already installed"
		return
	fi

	echo "Packages to install:"
	printf '  %s\n' "${missing_packages[@]}"

	echo ""
	if ! confirm "Install missing dependencies now?"; then
		logger_error "Required packages were not installed; aborting."
		return 1
	fi

	logger_info "Installing packages..."
	echo ""

	sudo pacman -Syu
	if ! "$AUR_HELPER" -S --needed "${missing_packages[@]}" </dev/tty; then
		logger_error "Package installation failed."
		logger_warn "Review the package-manager output for unresolved conflicts. Configuration was not installed."
		return 1
	fi
	logger_success "Package installation complete"
}

function download_release() {
	local release_url="https://github.com/dig1talGhost/NCTRN/releases/latest/download"
	local latest_url
	local version
	local arch
	local system_arch
	local archive_name

	for command in curl sha512sum; do
		if ! command -v "$command" >/dev/null 2>&1; then
			logger_error "Required command not found: $command"
			exit 1
		fi
	done
	if ! command -v bsdtar >/dev/null 2>&1 && ! command -v unzip >/dev/null 2>&1; then
		logger_error "Archive extraction requires bsdtar or unzip."
		exit 1
	fi

	latest_url=$(curl --fail --location --silent --show-error --retry 3 \
		--output /dev/null --write-out '%{url_effective}' \
		https://github.com/dig1talGhost/NCTRN/releases/latest)
	version="${latest_url##*/}"

	if [[ ! "$version" =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
		logger_error "Could not determine the latest NCTRN release version"
		exit 1
	fi

	system_arch=$(detect_arch)

	case "$system_arch" in
	amd64) arch="x86_64" ;;
	arm64) arch="aarch64" ;;
	esac

	archive_name="NCTRN-${version}-linux-${arch}.zip"

	NCTRN_TEMP_DIR=$(mktemp -d)
	trap 'rm -rf -- "$NCTRN_TEMP_DIR"' EXIT

	logger_info "Downloading NCTRN $version for Linux $arch..."
	curl --fail --location --silent --show-error --retry 3 \
		--output "$NCTRN_TEMP_DIR/$archive_name" "$release_url/$archive_name"
	curl --fail --location --silent --show-error --retry 3 \
		--output "$NCTRN_TEMP_DIR/sha512sum.txt" "$release_url/sha512sum.txt"

	if ! awk -v file="$archive_name" \
		'$2 == file && length($1) == 128 && $1 ~ /^[[:xdigit:]]+$/ { print; found = 1 }
		END { if (!found) exit 1 }' \
		"$NCTRN_TEMP_DIR/sha512sum.txt" >"$NCTRN_TEMP_DIR/expected-sha512sum.txt"; then
		logger_error "Checksum file has no valid entry for $archive_name"
		exit 1
	fi
	if ! (cd "$NCTRN_TEMP_DIR" && sha512sum --check --strict expected-sha512sum.txt); then
		logger_error "Release archive SHA-512 verification failed"
		exit 1
	fi

	if command -v bsdtar >/dev/null 2>&1; then
		bsdtar -xf "$NCTRN_TEMP_DIR/$archive_name" -C "$NCTRN_TEMP_DIR"
	else
		unzip -q "$NCTRN_TEMP_DIR/$archive_name" -d "$NCTRN_TEMP_DIR"
	fi

	if [[ ! -f "$NCTRN_TEMP_DIR/install.sh" || ! -f "$NCTRN_TEMP_DIR/setup.sh" ]]; then
		logger_error "The verified release archive is missing installer files"
		exit 1
	fi

	echo ""
	logger_success "Release archive integrity verified [ ✓ ]"
	NCTRN_VERIFIED_ARCHIVE=1 bash "$NCTRN_TEMP_DIR/install.sh" "$@"
}

# Main function
function main() {
	local PROJECT_ROOT
	PROJECT_ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"

	if [[ ! -f /etc/arch-release ]]; then
		logger_error "This installer is intended for Arch Linux."
		exit 1
	fi
	if [[ "$EUID" -eq 0 ]]; then
		logger_error "Run this installer as a regular user, not root."
		exit 1
	fi

	os=$(detect_os)
	arch=$(detect_arch)

	logger_success "Detected OS             :: ${os}   [ ✓ ]"
	logger_success "Detected Architecture   :: ${arch}   [ ✓ ]"

	pacman_config
	echo ""

	select_aur_helper
	if ! install_packages; then
		exit 1
	fi

	bash "$PROJECT_ROOT/setup.sh"
	logger_success "Installation is complete and you may now reboot"
}

if [[ "${NCTRN_VERIFIED_ARCHIVE:-0}" != "1" ]]; then
	sudo -v || exit
	greeter && download_release "$@"
	exit $?
fi
main
