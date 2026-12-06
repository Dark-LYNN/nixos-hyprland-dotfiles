#!/usr/bin/env bash
# argument 1
# - APP

APP_CLASS="$1"

if [ -z "$APP_CLASS" ]; then
  echo "Usage: $0 <window-class-name>"
  exit 1
fi

CLIENT=$(hyprctl clients -j | jq -c ".[] | select(.class == \"$APP_CLASS\")" | head -n1)

if [ -n "$CLIENT" ]; then
  ADDR=$(echo "$CLIENT" | jq -r '.address')
  WS=$(echo "$CLIENT" | jq -r '.workspace.id')
  hyprctl dispatch workspace "$WS"
  sleep 0.1
  hyprctl dispatch focuswindow address:$ADDR
else
  CMD=$(echo "$APP_CLASS" | cut -d'-' -f1 | tr '[:upper:]' '[:lower:]')
  "$CMD" &
fi

hideactive() {
  hyprctl dispatch focuswindow address:0 2>/dev/null || true
  hyprctl dispatch movetoworkspacesilent special:hidden,address:$(hyprctl activewindow -j | jq -r '.address') 2>/dev/null || \
  hyprctl dispatch workspace +0 2>/dev/null; hyprctl dispatch movetoworkspacesilent special:hidden 2>/dev/null
}
