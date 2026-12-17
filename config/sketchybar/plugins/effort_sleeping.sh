#!/usr/bin/env bash

# shellcheck disable=SC1091

source "${CONFIG_DIR}/icons.sh"

ORG_JSON_DIR="$HOME/.local/share/nvim/orgmode"
COUNT=$(
  jq '
    [
      .project[]
      | select(
          .is_archived == false
          and ((.tags // []) | index("Sleeping"))
        )
    ]
  ' "$ORG_JSON_DIR"/*.json |
    jq -s 'flatten | length'
)

if [[ $COUNT == 0 ]]; then
  sketchybar --set "$NAME" drawing=off
else
  sketchybar --set "$NAME" \
    icon="$ICON_SLEEPING" \
    label="$COUNT" \
    drawing=on
fi
