-- Ported from windowrules.conf
-- (the duplicate mouse binds from that file live in keybinds.lua)

-- Floating rules
hl.window_rule({ name = "float-file-progress",    match = { class = "^file_progress$" },    float = true })
hl.window_rule({ name = "float-confirm",         match = { class = "^confirm$" },           float = true })
hl.window_rule({ name = "float-dialog",          match = { class = "^dialog$" },            float = true })
hl.window_rule({ name = "float-download",        match = { class = "^download$" },          float = true })
hl.window_rule({ name = "float-notification",    match = { class = "^notification$" },      float = true })
hl.window_rule({ name = "float-error",           match = { class = "^error$" },             float = true })
hl.window_rule({ name = "float-splash",          match = { class = "^splash$" },            float = true })
hl.window_rule({ name = "float-confirmreset",   match = { class = "^confirmreset$" },       float = true })
hl.window_rule({ name = "float-open-file",       match = { title = "^Open File$" },         float = true })
hl.window_rule({ name = "float-branchdialog",    match = { title = "^branchdialog$" },      float = true }) -- cspell:disable-line
hl.window_rule({ name = "tile-lxappearance",     match = { class = "^Lxappearance$" },      tile  = true }) -- cspell:disable-line
hl.window_rule({ name = "float-rofi",            match = { class = "^Rofi$" },              float = true })
hl.window_rule({ name = "anim-popin-rofi",       match = { class = "^Rofi$" },              animation = "popin" }) -- cspell:disable-line
hl.window_rule({ name = "anim-none-emoji",       match = { class = "^emoji-picker$" },      animation = "none" })
hl.window_rule({ name = "float-file-roller",     match = { class = "^file-roller$" },       float = true })
hl.window_rule({ name = "fullscreen-wlogout-c",  match = { class = "^wlogout$" },           fullscreen = true })
hl.window_rule({ name = "float-wlogout-t",       match = { title = "^wlogout$" },           float = true })
hl.window_rule({ name = "fullscreen-wlogout-t",  match = { title = "^wlogout$" },           fullscreen = true })

-- Opacity rules
hl.window_rule({ name = "opacity-nautilus",    match = { class = "^nautilus$" },   opacity = 0.92 })
hl.window_rule({ name = "opacity-discord",     match = { class = "^discord$" },    opacity = 0.90 })
hl.window_rule({ name = "opacity-vesktop",     match = { class = "^vesktop$" },     opacity = 0.90 })
hl.window_rule({ name = "opacity-vscodium",    match = { class = "^VSCodium$" },   opacity = 0.90 })
hl.window_rule({ name = "opacity-antigravity", match = { class = "^Antigravity$" }, opacity = 0.96 })
hl.window_rule({ name = "opacity-obsidian",    match = { class = "^obsidian$" },   opacity = 0.88 })
hl.window_rule({ name = "tile-librewolf",      match = { class = "^librewolf$" },  tile = true })
hl.window_rule({ name = "tile-spotify",        match = { class = "^spotify$" },    tile = true })
hl.window_rule({ name = "opacity-neovim",      match = { class = "^neovim$" },     opacity = 1.00 })

-- Game rules
hl.window_rule({ name = "game-4564320", match = { class = "^steam_app_4564320$" },
    no_blur = true, border_size = 0, no_initial_focus = true })
-- AIRI
hl.window_rule({ name = "airi-tamagotchi", match = { class = "^proj-airi-stage-tamagotchi$" }, -- cspell:disable-line
    no_blur = true, border_size = 0, no_initial_focus = true,
    float = true, size = "438 504", center = true })

-- Window placement & workspaces
hl.window_rule({ name = "move-syncthing-tray", match = { title = "^(Syncthing Tray)( \\(.*\\))?$" }, move = "1350 0" })
hl.window_rule({ name = "ws2-discord",   match = { class = "^discord$" },                     workspace = 2 })
hl.window_rule({ name = "ws2-vesktop",   match = { class = "^vesktop$" },                   workspace = 2 })
hl.window_rule({ name = "ws2-firefox",   match = { class = "^firefox$" },                    workspace = 2 })
hl.window_rule({ name = "ws2-brave",     match = { class = "^Brave-browser$" },             workspace = 2 })
hl.window_rule({ name = "ws3-qbittorrent", match = { class = "^org.qbittorrent.qBittorrent$" }, workspace = 3 })
hl.window_rule({ name = "ws5-uget",      match = { class = "^uget-gt$" },                     workspace = 5 })
hl.window_rule({ name = "ws5-steam3679080", match = { class = "^steam_app_3679080$" },       workspace = 5 })
hl.window_rule({ name = "ws6-lutris",    match = { class = "^net.lutris.Lutris$" },         workspace = 6 })
hl.window_rule({ name = "ws6-steam",    match = { class = "^steam$" },                      workspace = 6 })

-- Floating windows
hl.window_rule({ name = "float-pip",        match = { class = "^()$", title = "^Picture in picture$" }, float = true })
hl.window_rule({ name = "float-steam-settings", match = { class = "^steam$", title = "^Steam Settings$" }, float = true })
hl.window_rule({ name = "float-steam-recordings", match = { class = "^steam$", title = "^Recordings & Screenshots$" }, float = true })
hl.window_rule({ name = "float-portal-gtk", match = { class = "^Xdg-desktop-portal-gtk$" },  float = true })
hl.window_rule({ name = "float-prism",      match = { title = "^.*Prism Launcher.*$" },     float = true })
hl.window_rule({ name = "float-protoncal",  match = { class = "^Brave-browser$", title = "^Proton Calendar$" }, float = true })
hl.window_rule({ name = "float-thunar-op",   match = { class = "^thunar$", title = "^File Operation Progress$" }, float = true })
hl.window_rule({ name = "float-waydroid",   match = { class = "^Waydroid$", title = "^Waydroid$" }, float = true })

-- Fix IntelliJ IDEs
hl.window_rule({ name = "jb-splash-center",  match = { class = "^jetbrains-.*$", title = "^splash$", float = true }, center = true })
hl.window_rule({ name = "jb-splash-nofocus", match = { class = "^jetbrains-.*$", title = "^splash$", float = true }, no_focus = true })
hl.window_rule({ name = "jb-splash-noborder", match = { class = "^jetbrains-.*$", title = "^splash$", float = true }, border_size = 0 })
hl.window_rule({ name = "jb-stayfocused",    match = { class = "^jetbrains-.*$", title = "^( )$", float = true }, stay_focused = true })
hl.window_rule({ name = "jb-blank-noborder", match = { class = "^jetbrains-.*$", title = "^( )$", float = true }, border_size = 0 })
hl.window_rule({ name = "jb-win-nofocus",    match = { class = "^jetbrains-.*$", title = "^win.*$", float = true }, no_focus = true })

-- Window sizes
hl.window_rule({ name = "size-godot-settings", match = { class = "^Godot$", title = "^(Project Settings.*)$" }, size = "900 600" })
hl.window_rule({ name = "size-godot-node",     match = { class = "^Godot$", title = "^(Create New Node)$" },     size = "600 800" })
hl.window_rule({ name = "size-godot-animlib", match = { class = "^Godot$", title = "^(Edit Animation Libraries)$" }, size = "800 600" })
hl.window_rule({ name = "size-protoncal",     match = { class = "^Brave-browser$", title = "^Proton Calendar$" }, size = "1100 975" })
hl.window_rule({ name = "size-waydroid",      match = { class = "^Waydroid$", title = "^Waydroid$" }, size = "1400 900" })

-- Popups & centering
hl.window_rule({ name = "float-godot-settings", match = { class = "^Godot$", title = "^(Project Settings.*)$" }, float = true })
hl.window_rule({ name = "noborder-godot-settings", match = { class = "^Godot$", title = "^(Project Settings.*)$" }, border_size = 0 })
hl.window_rule({ name = "center-godot-settings", match = { class = "^Godot$", title = "^(Project Settings.*)$" }, center = true })
hl.window_rule({ name = "center-godot-node",     match = { class = "^Godot$", title = "^(Create New Node)$" },     center = true })
hl.window_rule({ name = "center-godot-animlib",  match = { class = "^Godot$", title = "^(Edit Animation Libraries)$" }, center = true })
hl.window_rule({ name = "center-protoncal",     match = { class = "^Brave-browser$", title = "^Proton Calendar$" }, center = true })
hl.window_rule({ name = "center-thunar-op",      match = { class = "^thunar$", title = "^File Operation Progress$" }, center = true })
hl.window_rule({ name = "center-waydroid",       match = { class = "^Waydroid$", title = "^Waydroid$" }, center = true })
