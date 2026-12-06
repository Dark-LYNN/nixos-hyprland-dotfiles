#!/usr/bin/env bash
ADDR=$(hyprctl activewindow -j 2>/dev/null | jq -r '.address // empty')
if [ -z "$ADDR" ]; then
  exit 0
fi
hyprctl dispatch movetoworkspacesilent special:hidden,address:$ADDR >/dev/null 2>&1 || \
  hyprctl dispatch movetoworkspacesilent special:hidden >/dev/null 2>&1
