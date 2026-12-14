-------------------------
----- autostart.lua -----
-------------------------

hl.on("hyprland.start", function()
    -- Start noctalia
    hl.exec_cmd("uwsm app -- noctalia --daemon")
    -- Start hyprpolkitagent
    hl.exec_cmd("systemctl --user start hyprpolkitagent")
    -- Set cursor
    hl.exec_cmd("hyprctl setcursor Bibata-Modern-Ice 24")
    -- Load GTK settings
    hl.exec_cmd("~/src/Scripts/gtk.sh")
end)
