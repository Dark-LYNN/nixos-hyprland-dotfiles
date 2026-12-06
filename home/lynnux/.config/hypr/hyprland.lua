-- ─────────────────────────────────────────────────────────────
-- Hyprland config (Lua), ported from the old .conf files for
-- Hyprland >= 0.57, which no longer reads hyprland.conf at all
-- For some reason they decided to remove the .conf parser so a 
-- upgrade from nixos 26.05 to 26.11 just reset everything to 
-- default since .conf wasnt parsed anymore fuck yeah, love it.
-- ─────────────────────────────────────────────────────────────
local monitor1 = "HDMI-A-1"
local monitor2 = "eDP-1"

hl.monitor({
    output = monitor1,
    mode = "1920x1080@75",
    position = "0x0",
    scale = 1
})

hl.monitor({
    output = monitor2,
    mode = "1920x1080@60",
    position = "1920x0",
    scale = 1
})

-- Workspaces 1-4 live on monitor1, 5-7 on monitor2
hl.workspace_rule({workspace = 1, monitor = monitor1, default = true})
hl.workspace_rule({workspace = 2, monitor = monitor1, default = true})
hl.workspace_rule({workspace = 3, monitor = monitor1, default = true})
hl.workspace_rule({workspace = 4, monitor = monitor1, default = true})
hl.workspace_rule({workspace = 5, monitor = monitor2, default = true})
hl.workspace_rule({workspace = 6, monitor = monitor2, default = true})
hl.workspace_rule({workspace = 7, monitor = monitor2, default = true})

-- Split config
require("startup")
require("general")
require("animation")
require("keybinds")
require("windowrules")
