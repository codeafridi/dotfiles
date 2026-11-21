# A two-line prompt: where you are, and a mark to type after.
# No framework, no daemon, no async workers: two git calls per command.

autoload -Uz add-zsh-hook

typeset -g PROMPT_FIRST=1

_prompt_precmd() {
  local last=$?
  # The first prompt has no command behind it; do not paint it red because of
  # whatever the rc file left in $?.
  (( PROMPT_FIRST )) && last=0
  PROMPT_FIRST=0

  local dir="${PWD/#$HOME/~}"
  local git=""

  if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    local branch
    branch=$(git symbolic-ref --short HEAD 2>/dev/null) \
      || branch=$(git rev-parse --short HEAD 2>/dev/null)

    local dirty=""
    if [[ -n $(git status --porcelain --ignore-submodules -uno 2>/dev/null | head -1) ]]; then
      dirty=" %F{203}✗%f"
    fi
    git=" %F{240}on%f %F{214}${branch}%f${dirty}"
  fi

  local mark="%F{245}❯%f"
  (( last )) && mark="%F{203}❯%f"

  PROMPT="%F{245}${dir}%f${git}
${mark} "
  RPROMPT="%F{238}%D{%H:%M}%f"
}

_prompt_cleanup() {
  # A right prompt left behind scrolls badly; clear it once a command runs.
  RPROMPT=""
}

add-zsh-hook precmd _prompt_precmd
add-zsh-hook preexec _prompt_cleanup

# Shape for the very first prompt, before precmd has run.
PROMPT='%F{245}%~%f
%F{245}❯%f '
