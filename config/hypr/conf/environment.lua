---------------------------
----- environment.lua -----
---------------------------

-- General:
hl.env("XCURSOR_SIZE", "24")
hl.env("QT_QPA_PLATFORM", "wayland")
hl.env("GTK_THEME", "Tokyonight-Dark:dark")

-- XDG Desktop Portal:
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")

-- GTK:
hl.env("GDK_SCALE", "1")

-- Default Browser:
hl.env("BROWSER", "firefox-nightly")
hl.env("MOZ_ENABLE_WAYLAND", "1")
