# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

### Added by Zinit's installer
if [[ ! -f $HOME/.local/share/zinit/zinit.git/zinit.zsh ]]; then
    print -P "%F{33} %F{220}Installing %F{33}ZDHARMA-CONTINUUM%F{220} Initiative Plugin Manager (%F{33}zdharma-continuum/zinit%F{220})…%f"
    command mkdir -p "$HOME/.local/share/zinit" && command chmod g-rwX "$HOME/.local/share/zinit"
    command git clone https://github.com/zdharma-continuum/zinit "$HOME/.local/share/zinit/zinit.git" && \
        print -P "%F{33} %F{34}Installation successful.%f%b" || \
        print -P "%F{160} The clone has failed.%f%b"
fi

source "$HOME/.local/share/zinit/zinit.git/zinit.zsh"
autoload -Uz _zinit
(( ${+_comps} )) && _comps[zinit]=_zinit

# Load a few important annexes, without Turbo
# (this is currently required for annexes)
zinit light-mode for \
    zdharma-continuum/zinit-annex-as-monitor \
    zdharma-continuum/zinit-annex-bin-gem-node \
    zdharma-continuum/zinit-annex-patch-dl \
    zdharma-continuum/zinit-annex-rust

### End of Zinit's installer chunk

zinit ice depth=1
zinit light romkatv/powerlevel10k

zinit ice depth=1 wait lucid atload'_zsh_autosuggest_start'
zinit light zsh-users/zsh-autosuggestions

zinit ice depth=1 lucid
zinit light zdharma-continuum/fast-syntax-highlighting

zinit ice depth=1 lucid
zinit light bari-01/zsh-autocomplete
# needed to fork it since autocomplete broke autosuggestions compatibility
# upstream

autoload -Uz compinit
compinit
zstyle ':completion:*' completer _complete _match _approximate
zstyle ':completion:*:approximate:*' max-errors 3 numeric

zstyle ':completion:*' matcher-list \
    'm:{a-zA-Z}={A-Za-z}' \
    'r:|[._-]=* r:|=*' \
    'l:|=* r:|=*'

setopt GLOB_COMPLETE

#zstyle ':autocomplete:*' accept-exact '*(N)'
zstyle ':autocomplete:*' auto-select yes
zstyle ':autocomplete:*' insert-unambiguous yes
#bindkey -M menuselect '^M' .accept-line
#
#bindkey -M menuselect  '^[[D' .backward-char  '^[OD' .backward-char
#bindkey -M menuselect  '^[[C'  .forward-char  '^[OC'  .forward-char
#bindkey              '^I' menu-select
#bindkey "$terminfo[kcbt]" menu-select

# Optional: lazy load git prompt plugin
#zinit ice atload"echo 'Git plugin loaded'" lucid
#zinit snippet OMZP::git

setopt promptsubst

#source ~/.config/zshrc.d/dots-hyprland.zsh
#zinit snippet OMZT::agnoster
##zinit ice wait"!" atload"_zsh_highlight"
##zinit load zsh-users/zsh-syntax-highlighting
#zinit light zdharma-continuum/fast-syntax-highlighting

# History
HISTFILE=$HOME/.zsh_history
HISTSIZE=100000
SAVEHIST=100000
setopt appendhistory sharehistory inc_append_history hist_ignore_dups hist_ignore_space

ZSH_AUTOSUGGEST_STRATEGY=(match_prev_cmd history completion)
#ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=#8a8a8a"

autoload -Uz edit-command-line
zle -N edit-command-line
bindkey '^Xe' edit-command-line
bindkey '^X*' expand-word

zle -A forward-char forward-char-orig
bindkey -M viins '^F' forward-word
bindkey '^[[1;5C' forward-char-orig
bindkey -M viins "^[[1;5D" backward-word
WORDCHARS='*?_[]~=&;!#$%^(){}<>'

#autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
#zle -N up-line-or-beginning-search
#zle -N down-line-or-beginning-search
#bindkey '^[[A' up-line-or-beginning-search # Up arrow
#bindkey '^[[B' down-line-or-beginning-search # Down arrow
#[[ -n "${terminfo[kcuu1]}" ]] && bindkey "${terminfo[kcuu1]}" up-line-or-beginning-search
#[[ -n "${terminfo[kcud1]}" ]] && bindkey "${terminfo[kcud1]}" down-line-or-beginning-search

bindkey -M menuselect              '^I'         menu-complete
bindkey -M menuselect "$terminfo[kcbt]" reverse-menu-complete

bindkey -M menuselect  '^[[D' .backward-char  '^[OD' .backward-char
bindkey -M menuselect  '^[[C'  .forward-char  '^[OC'  .forward-char
bindkey -M menuselect '^[[H' .beginning-of-line
bindkey -M menuselect '^[[H' .end-of-line

bindkey -M menuselect '^M' .accept-line

source <(fzf --zsh)

# Bind Up/Down to fzf history search
#bindkey '^[[A' fzf-history-widget
#bindkey '^[[B' fzf-history-widget

##bindkey '^[[A' fzf-history
#bindkey "${terminfo[kcuu1]}" fzf-or-history

# Keybindings
#bindkey -e
bindkey "^[[H" beginning-of-line
bindkey "^[[F" end-of-line
bindkey "^[[3~" delete-char
bindkey '^h' backward-delete-char
bindkey '^?' backward-delete-char

# block cursor????
#echo -ne "\e[2 q"
zle_highlight=(
    region:standout
    special:standout
    suffix:bold
    isearch:underline
    paste:underline # remove flashbang, hiding cursor
)

export PATH="/home/a/.local/bin:/home/a/.config/emacs/bin:$PATH"
alias ls="eza -a --icons always"

#alias f='eval $(thefuck !!)'
f() {
    unfunction f
    eval "$(thefuck --alias f)"
    f "$@"
}
[[ -r "$HOME/.profile" ]] && source "$HOME/.profile"

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# pnpm
export PNPM_HOME="/home/a/.local/share/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end

ftlch() {
    [[ -z "$1" ]] && return 1
    #hyprctl dispatch "hl.dsp.exec_cmd('${$(whence -c "$1"):A}', { float = true })"
    local skip=${FTLCH_SKIP:-0}
    swaymsg -t subscribe -m '["window"]' |
    while IFS= read -r event; do
        [[ $(jq -r '.change' <<< "$event") == "new" ]] || continue
        if (( skip > 0 )); then
            ((skip--))
            continue
        fi
        local pid
        pid=$(jq -r '.container.pid // empty' <<< "$event")
        [[ -z "$pid" ]] && continue
        swaymsg "[pid=\"$pid\"] floating enable, resize set 60 ppt 65 ppt, move position center"
        break
    done &
    local watcher=$!
    "$@" 
    wait "$watcher"
}

typeset -g POWERLEVEL9K_INSTANT_PROMPT=quiet
