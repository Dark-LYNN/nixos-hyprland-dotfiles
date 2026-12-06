#!/usr/bin/env bash
ADDR=$(hyprctl clients -j | jq -r '.[] | select((.title|ascii_downcase|contains("xlibrary")) or .class=="XLibrary") | .address' | head -n1)
if [ -z "$ADDR" ]; then
  env ELECTRON_DISABLE_GPU=1 NIXOS_OZONE_WL=0 XDG_CURRENT_DESKTOP=GNOME XDG_SESSION_TYPE=x11 appimage-run /home/lynnux/Apps/XLibrary-3.1.0-x86_64.AppImage --ozone-platform=x11 --no-sandbox --disable-gpu --disable-dev-shm-usage >/dev/null 2>&1 &
  exit 0
fi
# Try to get window ID for xdotool if available
WINID=$(printf '0x%08x\n' $(echo $ADDR | cut -d'x' -f2))
if command -v xdotool >/dev/null 2>&1; then
  xdotool windowactivate $WINID 2>/dev/null || true
  xdotool windowmap $WINID 2>/dev/null || true
  xdotool windowraise $WINID 2>/dev/null || true
fi
ACTIVE=$(hyprctl activeworkspace -j | jq -r '.id')
hyprctl dispatch movetoworkspacesilent $ACTIVE,address:$ADDR >/dev/null 2>&1
hyprctl dispatch focuswindow address:$ADDR >/dev/null 2>&1
hyprctl dispatch bringactivetotop >/dev/null 2>&1
