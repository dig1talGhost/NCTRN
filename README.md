## NCTRN
Fully-featured [Noctalia](https://noctalia.dev) + [Hyprland](https://hypr.land) installer for [Archlinux](https://archlinux.org).

> [!WARNING]
> - This project is very new, which means it's not very stable at the momment

### Requirements
- A fresh Archlinux install (64-bit)

### Installation
First, make sure you have all pre-dependencies installed:
```bash
sudo pacman -S --needed --noconfirm curl git xdg-utils xdg-user-dirs vim networkmanager wireless_tools wpa_supplicant dialog os-prober mtools dosfstools base-devel linux-headers
```

Then, run this command to initiate the installer:
```bash
curl -fsSL https://raw.githubusercontent.com/dig1talGhost/NCTRN/main/install.sh | bash
```

**If you run into any issues, please create an issue using the [issue-template](.github/ISSUE_TEMPLATE/BUG_REPORT.md)**.

### Screenshots
<img src="assets/screenshots/screenshot.png"/>