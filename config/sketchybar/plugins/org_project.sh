#!/usr/bin/env bash

# shellcheck disable=SC1091

source "${CONFIG_DIR}/icons.sh"

ORG_JSON_DIR="$HOME/.local/share/nvim/orgmode"
PROJECT=$(
  jq '
    [
      .project[]
      | select(
          .is_archived == false
          and ((.tags // []) | index("Someday") | not)
          and ((.tags // []) | index("Effort") | not)
        )
    ]
  ' "$ORG_JSON_DIR"/*.json |
    jq -s 'flatten | length'
)

if [[ $PROJECT == 0 ]]; then
  sketchybar --set "$NAME" drawing=off
else
  sketchybar --set "$NAME" \
    icon="$ICON_NOTE" \
    label="$PROJECT" \
    drawing=on
fi
