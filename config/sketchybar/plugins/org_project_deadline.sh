#!/usr/bin/env bash

# shellcheck disable=SC1091

source "${CONFIG_DIR}/icons.sh"

ORG_JSON_DIR="$HOME/.local/share/nvim/orgmode"
DEADLINE_WARN=$(
  jq '
    [
      .project[]
      | select(
          .deadline_warning
          and .is_archived == false
        )
    ]
  ' "$ORG_JSON_DIR"/*.json | jq -s 'flatten | length'
)
DEADLINE_OVERDUE=$(
  jq '
    [
      .project[]
      | select(
          .deadline_overdue
          and .is_archived == false
        )
    ]
  ' "$ORG_JSON_DIR"/*.json | jq -s 'flatten | length'
)

if [[ $DEADLINE_WARN == 0 ]]; then
  sketchybar --set "$NAME" drawing=off
else
  if [[ $DEADLINE_OVERDUE == 0 ]]; then
    LABEL=$DEADLINE_WARN
  else
    LABEL="!$DEADLINE_OVERDUE/$DEADLINE_WARN"
  fi
  sketchybar --set "$NAME" \
    icon="$ICON_DEADLINE" \
    label="$LABEL" \
    drawing=on
fi
