#!/usr/bin/env sh
set -eu

## Edit this list to add/remove configs to sync
CONFIG_APPS="
ckb-next
dunst
fontconfig
glow
gtk-3.0
gtk-4.0
htop
hypr
kitty
lvim
fastfetch
nix
nixpkgs
nvim
protonfixes
qt5ct
qt6ct
rclone
rofi
systemd
waybar
wofi
yazi
zathura
"

## Top-level files in ~/.config to sync
CONFIG_FILES="
wofi-wifi-menu.sh
mimeapps.list
brave-flags.conf
"

## Top-level home dotfiles to sync (into home/lynnux/)
HOME_FILES="
.bashrc
.gitconfig
.profile
.xprofile
.zshrc
bin/mpv-url-handler
"

## Top-level home dirs to sync (into home/lynnux/)
HOME_DIRS="
terminal-profile
"

## Files/dirs excluded from every synced config (git junk, generated docs, thumbnails, etc.)
EXCLUDE="
.github
.git
doc
.vscode
.gitignore
queries
.ts
conf.d
bookmarks
default.target.wants
"

DEST="$(cd "$(dirname "$0")" && pwd)/home/lynnux/.config"
HOME_DEST="$(cd "$(dirname "$0")" && pwd)/home/lynnux"

EXCLUDE_ARGS=""
for pat in $EXCLUDE; do
    EXCLUDE_ARGS="$EXCLUDE_ARGS --exclude=$pat"
done

for app in $CONFIG_APPS; do
    src="$HOME/.config/$app"
    if [ -d "$src" ]; then
        mkdir -p "$DEST"
        rsync -a --delete --delete-excluded $EXCLUDE_ARGS --itemize-changes "$src/" "$DEST/$app/"
        echo "synced .config/$app"
        if [ "$app" = "rclone" ]; then
            for f in "$DEST/rclone/"*.conf; do
                [ -f "$f" ] || continue
                sed -i -E "s@^[[:space:]]*pass[[:space:]]*=.*@pass = REDACTED@" "$f"
                sed -i -E "s@(([0-9]{1,3}\.){3}[0-9]{1,3})((:[0-9]+))?@x.x.x.x\3@g" "$f"
                echo "scrubbed $f"
            done
        fi
        if [ "$app" = "ckb-next" ]; then
            rm -f "$DEST/ckb-next/ckb-next_backup_"*.conf
            for f in "$DEST/ckb-next/"*.conf; do
                [ -f "$f" ] || continue
                sed -i -E '/^0800/d; /^\[Devices\]/d' "$f"
                echo "scrubbed ckb-next.conf"
            done
        fi
    else
        echo "skip $app (not in ~/.config)"
    fi
done

for file in $CONFIG_FILES; do
    src="$HOME/.config/$file"
    if [ -f "$src" ]; then
        mkdir -p "$DEST"
        rsync -a --itemize-changes "$src" "$DEST/$file"
        echo "synced .config/$file"
    else
        echo "skip $file (not in ~/.config)"
    fi
done

for file in $HOME_FILES; do
    src="$HOME/$file"
    if [ -e "$src" ]; then
        mkdir -p "$(dirname "$HOME_DEST/$file")"
        rsync -aL --itemize-changes "$src" "$HOME_DEST/$file"
        echo "synced ~/$file"
        if [ "$file" = ".gitconfig" ]; then
            f="$HOME_DEST/.gitconfig"
            sed -i -E 's@^([[:space:]]*email[[:space:]]*=).*@\1 REDACTED@' "$f"
            sed -i -E '/^[[:space:]]*directory = /d' "$f"
            sed -i -E '/^\[safe\]/a\\tdirectory = /mnt/codes/Codes/@Github/@Dark-LYNN/nixos-hyprland-dotfiles' "$f"
            echo "scrubbed .gitconfig"
        fi
    else
        echo "skip $file (not in ~/)"
    fi
done

for dir in $HOME_DIRS; do
    src="$HOME/$dir"
    if [ -d "$src" ]; then
        mkdir -p "$HOME_DEST"
        rsync -aL --delete --delete-excluded $EXCLUDE_ARGS --itemize-changes "$src/" "$HOME_DEST/$dir/"
        echo "synced ~/$dir"
    else
        echo "skip $dir (not in ~/)"
    fi
done
