------------------------
----- hyprland.lua -----
------------------------

-- Initialization:
require("conf.monitor")
require("conf.autostart")

-- General:
require("conf.environment")
require("conf.keyboard")
require("conf.window")
require("conf.layouts")
require("conf.misc")
require("conf.keybindings")
require("conf.windowrules")
require("conf.animations-high")

-- Load Noctalia colors
require("noctalia").apply_theme()

-- Virtual machine environment:
-- require("conf.kvm")

-- Environment for xdg-desktop-portal-hyprland & secure keyring:
hl.on("hyprland.start", function()
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    hl.exec_cmd("gnome-keyring-daemon --start --components=secrets")
end)
