# ghq
_ghq_src() {
  local selected_dir=$(ghq list | fzf --prompt="repo > " --layout="reverse" --query="$LBUFFER")
  if [ -n "$selected_dir" ]; then
    BUFFER="cd $(ghq root)/${selected_dir}"
    zle accept-line
  fi
  zle clear-screen
}
zle -N _ghq_src

# qmd
qq() {
  local line file hit errlog
  errlog=$(mktemp)
  line=$(qmd query "$*" --all --json --full-path --min-score 0.3 2>"$errlog" |
    jq -r '.[] | [(((.score // 0) * 100 | round) / 100 | tostring), (if (.title // "") == "" then (.file | split("/") | .[-1]) else .title end), .file, (.line // 1)] | @tsv' |
    fzf --delimiter=$'\t' --with-nth=1,2 --prompt='qmd> ' \
      --preview 'echo "score: {1}"; bat --color=always --style=numbers --paging=never --highlight-line {4} {3}' \
      --preview-window='right,60%,wrap,+{4}-4')
  if [ -z "$line" ]; then
    [ -s "$errlog" ] && cat "$errlog" >&2
    rm -f "$errlog"
    return 0
  fi
  rm -f "$errlog"

  file=$(printf '%s' "$line" | cut -f3)
  hit=$(printf '%s' "$line" | cut -f4)
  if [ -f "$file" ]; then
    case "${EDITOR:-nvim}" in
    *nvim* | *vim* | *vi) ${EDITOR:-nvim} "+$hit" "$file" ;;
    *) ${EDITOR:-nvim} "$file" ;;
    esac
  else
    echo "qs: file not found: $file" >&2
    return 1
  fi
}
