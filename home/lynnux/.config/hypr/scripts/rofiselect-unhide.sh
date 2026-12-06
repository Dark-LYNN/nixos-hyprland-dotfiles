#!/usr/bin/env bash
# list hidden/minimized-like windows (special:hidden) with titles
mapfile -t LINES < <(hyprctl clients -j | jq -r '.[] | "\(.address)|\(.workspace.name)|\(.class)|\(.title)"')
if [ ${#LINES[@]} -eq 0 ]; then
  exit 0
fi
CHOICE=$(printf '%s\n' "${LINES[@]}" | rofi -dmenu -i -p "Unhide" | cut -d'|' -f1)
[ -z "$CHOICE" ] && exit 0
ACTIVE=$(hyprctl activeworkspace -j | jq -r '.id')
hyprctl dispatch movetoworkspacesilent $ACTIVE,address:$CHOICE >/dev/null 2>&1
hyprctl dispatch focuswindow address:$CHOICE >/dev/null 2>&1
hyprctl dispatch bringactivetotop >/dev/null 2>&1
