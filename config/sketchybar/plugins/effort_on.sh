#!/usr/bin/env bash

# shellcheck disable=SC1091

source "$CONFIG_DIR/color.sh"
source "${CONFIG_DIR}/icons.sh"

NOTES_DIR="$HOME/notes"
COUNT=$(rg -l "^  - effort/on$" -g "!x/" "$NOTES_DIR" | wc -l | tr -d ' ')

if [[ $COUNT == 0 ]]; then
  sketchybar --set "$NAME" drawing=off
elif [[ $COUNT -ge 5 ]]; then
  sketchybar --set "$NAME" \
    icon.color="$COLOR_RED" \
    icon="$ICON_ON" \
    label="$COUNT" \
    drawing=on
else
  sketchybar --set "$NAME" \
    icon.color="$COLOR_CYAN" \
    icon="$ICON_ON" \
    label="$COUNT" \
    drawing=on
fi
