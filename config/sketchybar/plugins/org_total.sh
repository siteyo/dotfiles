#!/usr/bin/env bash

# shellcheck disable=SC1091

source "${CONFIG_DIR}/icons.sh"

ORG_JSON_DIR="$HOME/.local/share/nvim/orgmode"
TOTAL=$(
  jq '
    select((input_filename | split("/")[-1]) != "inbox.json")
    | [
        .todo[]
        | select(
            .todo_type == "TODO"
            and ((.tags // []) | index("Someday") | not)
            and ((.tags // []) | index("Wishlist") | not)
            and .is_archived == false
          )
      ]
  ' "$ORG_JSON_DIR"/*.json |
    jq -s 'flatten | length'
)

if [[ $TOTAL == 0 ]]; then
  sketchybar --set "$NAME" drawing=off
else
  sketchybar --set "$NAME" \
    icon="$ICON_LIST" \
    label="$TOTAL" \
    drawing=on
fi
