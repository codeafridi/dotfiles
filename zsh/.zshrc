# jobwatch is done; this is the shell config

# ---------------------------------------------------------------------------
# History
# ---------------------------------------------------------------------------
HISTFILE="${XDG_STATE_HOME:-$HOME/.local/state}/zsh/history"
HISTSIZE=20000
SAVEHIST=20000
mkdir -p "${HISTFILE:h}" 2>/dev/null

setopt HIST_IGNORE_ALL_DUPS HIST_IGNORE_SPACE HIST_REDUCE_BLANKS
setopt SHARE_HISTORY INC_APPEND_HISTORY
setopt EXTENDED_HISTORY

# ---------------------------------------------------------------------------
# Options
# ---------------------------------------------------------------------------
setopt AUTO_CD AUTO_PUSHD PUSHD_IGNORE_DUPS
setopt INTERACTIVE_COMMENTS NO_BEEP
setopt PROMPT_SUBST

# ---------------------------------------------------------------------------
# Completion: compinit once, cached for a day
# ---------------------------------------------------------------------------
autoload -Uz compinit
_zcompdump="${XDG_CACHE_HOME:-$HOME/.cache}/zsh/compdump"
mkdir -p "${_zcompdump:h}" 2>/dev/null
# Rebuild the dump once a day; otherwise reuse it (the -C skips the audit).
if [[ -n "$(find "$_zcompdump" -mmin -1440 2>/dev/null)" ]]; then
  compinit -C -d "$_zcompdump"
else
  compinit -d "$_zcompdump"
fi

zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}' 'l:|=* r:|=*'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
unsetopt menu_complete
setopt COMPLETE_IN_WORD

# ---------------------------------------------------------------------------
# Editing
# ---------------------------------------------------------------------------
bindkey -e
bindkey '^[[1;5C' forward-word
bindkey '^[[1;5D' backward-word

# ---------------------------------------------------------------------------
# PATH
# ---------------------------------------------------------------------------
path=(
  "$HOME/.local/bin"
  "$HOME/go/bin"
  "$HOME/.venvs/lint/bin"
  "${XDG_DATA_HOME:-$HOME/.local/share}/cargo/bin"
  $path
)

# ---------------------------------------------------------------------------
# Local pieces
# ---------------------------------------------------------------------------
# $0 is the shell, not this file; %x is the file being sourced.
_dotfiles="${${(%):-%x}:A:h}"

[[ -r "$_dotfiles/prompt.zsh" ]] && source "$_dotfiles/prompt.zsh"
[[ -r "$_dotfiles/aliases.zsh" ]] && source "$_dotfiles/aliases.zsh"

# Machine-local additions stay out of git.
[[ -r "$_dotfiles/local.zsh" ]] && source "$_dotfiles/local.zsh"
