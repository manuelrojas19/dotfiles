# Dracula colors for Powerlevel10k, zsh plugins and CLI tools
typeset -g POWERLEVEL9K_DIR_FOREGROUND='#bd93f9'
typeset -g POWERLEVEL9K_DIR_SHORTENED_FOREGROUND='#6272a4'
typeset -g POWERLEVEL9K_DIR_ANCHOR_FOREGROUND='#bd93f9'
typeset -g POWERLEVEL9K_VCS_CLEAN_FOREGROUND='#50fa7b'
typeset -g POWERLEVEL9K_VCS_UNTRACKED_FOREGROUND='#8be9fd'
typeset -g POWERLEVEL9K_VCS_MODIFIED_FOREGROUND='#f1fa8c'
typeset -g POWERLEVEL9K_PROMPT_CHAR_OK_{VIINS,VICMD,VIVIS,VIOWR}_FOREGROUND='#50fa7b'
typeset -g POWERLEVEL9K_PROMPT_CHAR_ERROR_{VIINS,VICMD,VIVIS,VIOWR}_FOREGROUND='#ff5555'
typeset -g POWERLEVEL9K_STATUS_{OK,OK_PIPE}_FOREGROUND='#50fa7b'
typeset -g POWERLEVEL9K_STATUS_{ERROR,ERROR_SIGNAL,ERROR_PIPE}_FOREGROUND='#ff5555'
typeset -g POWERLEVEL9K_COMMAND_EXECUTION_TIME_FOREGROUND='#ffb86c'
typeset -g POWERLEVEL9K_TIME_FOREGROUND='#6272a4'
# Remap the remaining 256-color defaults from ~/.p10k.zsh to Dracula
() {
  emulate -L zsh
  local -A map
  local hex n nums name val
  for hex nums in \
    '#50fa7b' '34 35 70 72 76 106' \
    '#8be9fd' '31 32 33 37 38 39 66 67 68 74 81 110 117' \
    '#bd93f9' '96 99 129 134 135' \
    '#ff79c6' '125 161 168' \
    '#ffb86c' '94 130 172 208 215' \
    '#ff5555' '160 166 196' \
    '#f1fa8c' '178 180 220' \
    '#6272a4' '103 240 244 246 248' \
    '#f8f8f2' '255'
  do
    for n in ${=nums}; do map[$n]=$hex; done
  done

  # Plain numeric color settings
  for name in ${(k)parameters[(I)POWERLEVEL9K_*(FOREGROUND|_COLOR)]}; do
    val=${(P)name}
    [[ -n $val && -n $map[$val] ]] && typeset -g $name=$map[$val]
  done

  # Colors embedded as %NNNF in prompt strings and in the git status formatter
  for n hex in ${(kv)map}; do
    for name in ${(k)parameters[(I)POWERLEVEL9K_*(PREFIX|SEPARATOR|EXPANSION)]}; do
      val=${(P)name}
      [[ $val == *%${n}F* ]] && typeset -g $name=${val//\%${n}F/%F\{$hex\}}
    done
    (( $+functions[my_git_formatter] )) &&
      functions[my_git_formatter]=${functions[my_git_formatter]//\%${n}F/%F\{$hex\}}
  done

  typeset -g POWERLEVEL9K_BACKGROUND='#21222c'
}
(( ! $+functions[p10k] )) || p10k reload

ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#6272a4'
typeset -gA ZSH_HIGHLIGHT_STYLES
ZSH_HIGHLIGHT_STYLES[command]='fg=#50fa7b'
ZSH_HIGHLIGHT_STYLES[builtin]='fg=#8be9fd'
ZSH_HIGHLIGHT_STYLES[alias]='fg=#50fa7b'
ZSH_HIGHLIGHT_STYLES[function]='fg=#50fa7b'
ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=#ff5555'
ZSH_HIGHLIGHT_STYLES[reserved-word]='fg=#ff79c6'
ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=#f1fa8c'
ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=#f1fa8c'
ZSH_HIGHLIGHT_STYLES[path]='fg=#f8f8f2,underline'

export BAT_THEME="Dracula"
export FZF_DEFAULT_OPTS='--color=fg:#f8f8f2,bg:#1e1f29,hl:#bd93f9,fg+:#f8f8f2,bg+:#44475a,hl+:#bd93f9,info:#ffb86c,prompt:#50fa7b,pointer:#ff79c6,marker:#ff79c6,spinner:#ffb86c,header:#6272a4'
(( ! $+commands[fzf] )) || source <(fzf --zsh)
if (( $+commands[eza] )); then
  alias ls='eza --icons --group-directories-first'
  alias ll='eza -lah --icons --git --group-directories-first'
  alias tree='eza --tree --icons'
fi

# Folders in Dracula purple (ANSI "blue" slot) for ls, eza and tab completion
export LS_COLORS="${LS_COLORS/di=1;36/di=1;34}"
export EZA_COLORS="di=1;34"
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
