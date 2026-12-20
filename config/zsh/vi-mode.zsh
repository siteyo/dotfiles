function zvm_config() {
  ZVM_LINE_INIT_MODE=$ZVM_MODE_NORMAL
  ZVM_KEYTIMEOUT=0.5
  ZVM_VI_SEARCH_IN_BUFFER=true
}

function zvm_after_init() {
  if command -v fzf >/dev/null; then
    source <(fzf --zsh)
  fi

  bindkey -M vicmd 'H' beginning-of-line
  bindkey -M vicmd 'L' end-of-line
}

function zvm_after_lazy_keybindings() {
  zvm_bindkey vicmd ';' zvm_ex_command
  zvm_bindkey vicmd ':' vi-repeat-find
}
