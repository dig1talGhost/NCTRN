------------------------
----- hyprland.lua -----
------------------------

-- Initialization:
require("conf.environment")
require("conf.monitor")

-- General:
require("conf.keyboard")
require("conf.window")
require("conf.layouts")
require("conf.misc")
require("conf.keybindings")
require("conf.windowrules")
require("conf.animations-high")

-- Virtual machine environment:
-- require("conf.kvm")

-- Load noctalia colors:
require("noctalia").apply_theme()

-- Start applications:
hl.on("hyprland.start", function()
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    hl.exec_cmd("gnome-keyring-daemon --start --components=secrets")
    hl.exec_cmd("uwsm app -- noctalia --daemon")
    hl.exec_cmd("hyprctl setcursor Bibata-Modern-Ice 24")
end)
