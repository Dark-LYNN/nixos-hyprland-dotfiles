-- Ported from startup.conf (env vars + exec-once)
------------------
-- ENVIRONMENT --
------------------
hl.env("_JAVA_AWT_WM_NONREPARENTING", "1")
hl.env("XCURSOR_THEME", "Vimix-cursors")
hl.env("XCURSOR_SIZE", "32")
hl.env("GDK_BACKEND", "wayland,x11")
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")
hl.env("QT_AUTO_SCREEN_SCALE_FACTOR", "1")
hl.env("MOZ_ENABLE_WAYLAND", "1")
hl.env("GDK_SCALE", "1")
hl.env("WLR_NO_HARDWARE_CURSORS", "1")
hl.env("LIBVA_DRIVER_NAME", "nvidia")
hl.env("XDG_DATA_DIRS",
       "/var/lib/flatpak/exports/share:/home/lynnux/.local/share/flatpak/exports/share:/nix/store/kwzbq49nblsbhbd9li28qwr7qmr29rff-desktops/share") -- cspell:disable-line
hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")
hl.env("GTK_THEME", "Adwaita-dark")

---------------
-- AUTOSTART --
---------------

hl.on("hyprland.start", function()
    hl.exec_cmd(
        "dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")

    hl.exec_cmd("~/.config/hypr/scripts/xdg")
    hl.exec_cmd("~/.config/hypr/import-gsettings.sh")
    -- hl.exec_cmd("~/.config/hypr/fix_ide.sh")

    hl.exec_cmd(
        "systemctl --user import-environment DISPLAY WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")

    hl.exec_cmd(
        "/run/current-system/sw/libexec/polkit-gnome-authentication-agent-1") -- cspell:disable-line
    hl.exec_cmd(
        "eval $(gnome-keyring-daemon --start --components=pkcs11,secrets,ssh,gpg)")

    -- Status bar :)
    -- snixembed steals org.kde.StatusNotifierWatcher from waybar's tray module,
    -- which hides SNI icons (qbittorrent, vesktop, ckb-next). Waybar speaks SNI natively.
    -- hl.exec_cmd("snixembed")
    hl.exec_cmd(
        "waybar -c ~/.config/waybar/configs/config -s ~/.config/waybar/styling/style.css")

    -- Notification
    hl.exec_cmd("dunst")

    -- Wallpaper
    hl.exec_cmd("swaybg -o \\* -i ~/.config/hypr/wallpapers/001.png -m fill")

    -- GTK
    hl.exec_cmd(
        [[dconf write /org/gnome/desktop/interface/gtk-theme "'Adwaita-dark'"]])
    hl.exec_cmd(
        [[dconf write /org/gnome/desktop/interface/icon-theme "'Flat-Remix-Red-Dark'"]])
    hl.exec_cmd(
        [[dconf write /org/gnome/desktop/interface/document-font-name "'Noto Sans Medium 11'"]])
    hl.exec_cmd(
        [[dconf write /org/gnome/desktop/interface/font-name "'Noto Sans Medium 11'"]])
    hl.exec_cmd(
        [[dconf write /org/gnome/desktop/interface/monospace-font-name "'Noto Sans Mono Medium 11'"]])

    -- Corsair peripherals
    hl.exec_cmd("ckb-next")

    -- change pip when needed
    -- hl.exec_cmd("~/.config/hypr/scripts/pip_follower.sh")
end)
