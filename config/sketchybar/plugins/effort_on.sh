#!/usr/bin/env bash

# shellcheck disable=SC1091

source "$CONFIG_DIR/color.sh"
source "${CONFIG_DIR}/icons.sh"

ORG_JSON_DIR="$HOME/.local/share/nvim/orgmode"
COUNT=$(
  jq '
    [
      .project[]
      | select(
          .is_archived == false
          and ((.tags // []) | index("On"))
        )
    ]
  ' "$ORG_JSON_DIR"/*.json |
    jq -s 'flatten | length'
)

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
