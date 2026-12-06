-- Ported from colors.conf + general.conf
-- colors.conf
local primary = "0xFFC1C1FF"
local disabled = "0xFF454558"

hl.config({
    xwayland = {force_zero_scaling = true},

    general = {
        layout = "dwindle",
        gaps_in = 2,
        gaps_out = 2,
        gaps_workspaces = true,
        border_size = 2,
        col = {active_border = primary, inactive_border = disabled}
    },

    decoration = {
        rounding = 7
        -- blur disabled in old config (commented out there)
    },

    dwindle = {force_split = 2, preserve_split = true},

    master = {new_on_top = true},

    misc = {
        disable_hyprland_logo = true,
        disable_splash_rendering = true,
        mouse_move_enables_dpms = true,
        vrr = 0,
        animate_manual_resizes = true,
        mouse_move_focuses_monitor = true,
        enable_swallow = true
    }
})

-- gesture = 3, horizontal, workspace
hl.gesture({fingers = 3, direction = "horizontal", action = "workspace"})

-- Blur for waybar (old layerrule)
hl.layer_rule({name = "waybar-blur", match = {namespace = "waybar"}, blur = 1})
