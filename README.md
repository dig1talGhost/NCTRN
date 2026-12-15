## NCTRN
Fully-featured [Noctalia](https://noctalia.dev) + [Hyprland](https://hypr.land) desktop installer for [Archlinux](https://archlinux.org).

> [!WARNING]
> - This project is very new, which means it's not very stable at the momment
> - Please consider trying in a VM instead of blindly running the installer on your main machine

#### Before you start
It is recommended to have a minimal, up-to-date arch-base installation. \
In your new [`Arch`](https://archlinux.org/) install, make sure **all needed dependencies** are installed before installing [`NCTRN`](https://github.com/dig1talGhost/NCTRN):
```bash
sudo pacman -S --needed --noconfirm curl git xdg-utils xdg-user-dirs vim networkmanager wireless_tools wpa_supplicant dialog os-prober mtools dosfstools base-devel linux-headers
```

Also, make sure you have created all your user directories:
```bash
xdg-user-dirs-update && mkdir -p "$HOME/.config"
```

#### Installation
Run this command to initiate the installer:
```bash
curl -fsSL https://raw.githubusercontent.com/dig1talGhost/NCTRN/main/install.sh | bash
```

#### Main Apps
- Terminal: `ghostty`
- Browser: `firefox-nightly`
- File Manager: `luciole`
- Compositor: `hyprland` (uwsm managed)

#### General keybinds
- `SUPER` + `RETURN` : ghostty
- `SUPER` + `B` : firefox-nightly
- `SUPER` + `Q` : kill active window
- `SUPER` + `SHIFT` + `N` : trigger screenshot utility
- `SUPER` + `CTRL` + `M` : kill hyprland

**If you run into any issues, please create an issue using the [issue-template](.github/ISSUE_TEMPLATE/BUG_REPORT.md)**.

### Screenshots
<img src="assets/screenshots/screenshot.png"/>
<img src="assets/screenshots/screenshot-02.png"/>
<img src="assets/screenshots/screenshot-03.png"/>
<img src="assets/screenshots/screenshot-04.png"/>