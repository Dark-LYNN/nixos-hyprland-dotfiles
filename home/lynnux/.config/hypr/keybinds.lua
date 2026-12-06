-- Ported from keybinds.conf
local mainMod = "SUPER" -- $mainMod
local secondMod = "ALT" -- $secondMod
local primeMod = "SUPER + ALT" -- $primeMod
local viewMod = "CTRL + SUPER" -- $viewMod
local controlMod = "CTRL + SHIFT" -- $controlMod
local BSMOD = "SUPER + SHIFT + CTRL" -- $BSMOD

local terminal = "kitty"
local browser = "Brave-browser"
local fileManager = "nautilus"
local dc = "discord"
local code = "codium"
local menu = "wofi"

-- Core window actions
hl.bind(mainMod .. " + SPACE", hl.dsp.window.float({action = "toggle"})) -- togglefloating
hl.bind(primeMod .. " + R", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen(0))
hl.bind(primeMod .. " + P", hl.dsp.window.pseudo()) -- dwindle
hl.bind(primeMod .. " + J", hl.dsp.layout("togglesplit")) -- dwindle

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left", hl.dsp.focus({direction = "l"}))
hl.bind(mainMod .. " + right", hl.dsp.focus({direction = "r"}))
hl.bind(mainMod .. " + up", hl.dsp.focus({direction = "u"}))
hl.bind(mainMod .. " + down", hl.dsp.focus({direction = "d"}))

-- Switch workspaces with mainMod + [0-9]
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({workspace = i}))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({workspace = i}))
end

-- Special workspace (scratchpad)
hl.bind(primeMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(primeMod .. " + SHIFT + S",
        hl.dsp.window.move({workspace = "special:magic"}))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({workspace = "e+1"}))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({workspace = "e-1"}))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), {mouse = true})
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), {mouse = true})

-- Resize windows (repeat on hold)
hl.bind(primeMod .. " + Right", hl.dsp.window.resize({x = 60, y = 0}),
        {repeating = true})
hl.bind(primeMod .. " + Left", hl.dsp.window.resize({x = -60, y = 0}),
        {repeating = true})
hl.bind(primeMod .. " + Up", hl.dsp.window.resize({x = 0, y = -60}),
        {repeating = true})
hl.bind(primeMod .. " + Down", hl.dsp.window.resize({x = 0, y = 60}),
        {repeating = true})

-- Multimedia keys for volume, audio control etc
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"))
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"))
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"))
hl.bind("XF86AudioRaiseVolume",
        hl.dsp.exec_cmd("~/.config/dunst/scripts/volume.sh I"))
hl.bind("XF86AudioLowerVolume",
        hl.dsp.exec_cmd("~/.config/dunst/scripts/volume.sh D"))

hl.bind("XF86MonBrightnessUp",
        hl.dsp.exec_cmd("~/.config/dunst/scripts/brightness.sh +5"),
        {locked = true, repeating = true})
hl.bind("XF86MonBrightnessDown",
        hl.dsp.exec_cmd("~/.config/dunst/scripts/brightness.sh 5-"),
        {locked = true, repeating = true})

-- External monitor brightness
hl.bind(viewMod .. " + F12",
        hl.dsp.exec_cmd("~/.config/dunst/scripts/brightness_external.sh 5"),
        {repeating = true})
hl.bind(viewMod .. " + F11",
        hl.dsp.exec_cmd("~/.config/dunst/scripts/brightness_external.sh -5"),
        {repeating = true})

-- Screen shots
-- cropper
hl.bind(BSMOD .. " + C",
        hl.dsp.exec_cmd("~/.config/hypr/scripts/screenshots.sh C S"))
-- full
hl.bind(BSMOD .. " + F",
        hl.dsp.exec_cmd("~/.config/hypr/scripts/screenshots.sh F"))
-- full and clipboard
hl.bind(BSMOD .. " + S",
        hl.dsp.exec_cmd("~/.config/hypr/scripts/screenshots.sh F S"))
hl.bind(mainMod .. " + Print",
        hl.dsp.exec_cmd("~/.config/hypr/scripts/screenshots.sh S S"))

-- Screen recorder
-- hl.bind(BSMOD .. " + R", hl.dsp.exec_cmd("wf-recorder -g \"$(slurp)\""))

-- Locked multimedia variants
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), {locked = true})
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"),
        {locked = true})
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), {locked = true})

-- Applications
hl.bind(secondMod .. " + SPACE", hl.dsp.exec_cmd(terminal .. " -e zsh"))
hl.bind(controlMod .. " + Q", hl.dsp.exec_cmd("wlogout"))
hl.bind(mainMod .. " + C", hl.dsp.window.close()) -- killactive
hl.bind(primeMod .. " + C",
        hl.dsp.exec_cmd("~/.config/hypr/scripts/hide-active.sh"))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd("rofimoji -a copy"))
hl.bind(mainMod .. " + Q", hl.dsp
            .exec_cmd(
            "~/.config/hypr/scripts/app-toggle.sh \"" .. browser .. "\""))
hl.bind(mainMod .. " + A", hl.dsp.exec_cmd(code))
hl.bind(mainMod .. " + W", hl.dsp
            .exec_cmd("~/.config/hypr/scripts/app-toggle.sh \"" .. dc .. "\""))
hl.bind(mainMod .. " + U", hl.dsp.exec_cmd("xdman"))
hl.bind(mainMod .. " + G", hl.dsp.exec_cmd("gitkraken"))
hl.bind(mainMod .. " + Z", hl.dsp.exec_cmd("wofi --show drun"))
hl.bind(mainMod .. " + O", hl.dsp.exec_cmd(fileManager))
hl.bind(primeMod .. " + X",
        hl.dsp.exec_cmd("~/.config/hypr/scripts/wofiselect-unhide.sh"))
