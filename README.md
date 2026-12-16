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

#### Monitor(s) configuration
To configure your monitor(s), you need to edit [`monitor.lua`](/config/hypr/conf/monitor.lua).

> [!TIP]
> - Run `hyprctl monitors` to detect and list all available monitors.

Here's an example configuration in [`monitor.lua`](/config/hypr/conf/monitor.lua):
```lua
hl.monitor({
       output    = "eDP-1",
    	mode      = "1920x1080@120.035",
    	position  = "2048x0",
    	scale     = "1",
})
```

Optionally, you can set your monitor(s) as env variables for extra compatibility. \
Edit [`environment.lua`](/config/hypr/conf/environment.lua) and change the values of the following env variables to match your monitor(s):
```lua
-- Monitor(s):
hl.env("PRIMARY_MONITOR", "eDP-1")
```

Visit [`🖥 Hyprland Wiki`](https://wiki.hypr.land/configuring/core/monitors/) to learn more about configuring your monitor(s)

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

#### Neovim, firefox and VSCodium
- Configurations for `firefox` and `VSCodium` will be added soon.
- My `Neovim` config lives [here](https://github.com/dig1talGhost/nvim) (not included by default in NCTRN).

**If you run into any issues, please create an issue using the [issue-template](.github/ISSUE_TEMPLATE/BUG_REPORT.md)**.

### Screenshots
<img src="assets/screenshots/screenshot.png"/>
<img src="assets/screenshots/screenshot-02.png"/>
<img src="assets/screenshots/screenshot-03.png"/>
<img src="assets/screenshots/screenshot-04.png"/>