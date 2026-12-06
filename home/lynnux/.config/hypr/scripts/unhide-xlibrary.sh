#!/usr/bin/env bash
ADDR=$(hyprctl clients -j | jq -r '.[] | select(.class=="XLibrary" or (.title|ascii_downcase|contains("xlibrary"))) | .address' | head -n1)
if [ -z "$ADDR" ]; then
  ADDR=$(hyprctl clients -j | jq -r '.[] | select(.title | contains("XLibrary")) | .address' | head -n1)
fi
if [ -z "$ADDR" ]; then
  appimage-run /home/lynnux/Apps/XLibrary-3.1.0-x86_64.AppImage --ozone-platform=x11 --no-sandbox --disable-gpu --disable-dev-shm-usage >/dev/null 2>&1 &
  exit 0
fi
ACTIVE=$(hyprctl activeworkspace -j | jq -r '.id')
hyprctl dispatch movetoworkspacesilent $ACTIVE,address:$ADDR >/dev/null 2>&1 || hyprctl dispatch movetoworkspace $ACTIVE,address:$ADDR >/dev/null 2>&1
hyprctl dispatch focuswindow address:$ADDR >/dev/null 2>&1
hyprctl dispatch bringactivetotop >/dev/null 2>&1
