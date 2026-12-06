#!/usr/bin/env bash
# List windows in special:hidden (put there by SUPER+ALT+C) and restore selection via wofi
CLIENTS=$(hyprctl clients -j)
LINES=$(echo "$CLIENTS" | jq -r '.[] | select(.workspace.name=="special:hidden") | "\(.address) | \(.class) — \(.title)"')

if [ -z "$LINES" ]; then
  notify-send "Unhide" "No hidden windows in special:hidden" 2>/dev/null || true
  exit 0
fi

CHOICE=$(printf '%s\n' "$LINES" | wofi --show dmenu -p "Unhide" | cut -d'|' -f1 | awk '{print $1}')
[ -z "$CHOICE" ] && exit 0

ACTIVE=$(hyprctl activeworkspace -j | jq -r '.id')
hyprctl dispatch movetoworkspacesilent "$ACTIVE,address:$CHOICE" >/dev/null 2>&1
hyprctl dispatch focuswindow "address:$CHOICE" >/dev/null 2>&1
hyprctl dispatch bringactivetotop >/dev/null 2>&1
