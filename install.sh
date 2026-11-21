#!/usr/bin/env bash
# Link this repo's zsh config into $HOME, keeping a copy of whatever was there.
set -euo pipefail

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
stamp="$(date +%Y%m%d-%H%M%S)"
backup="$HOME/.dotfiles-backup/$stamp"
dry_run=0

usage() {
  cat <<'EOF'
usage: ./install.sh [--dry-run]

Backs up the current ~/.zshrc and links the one from this repo.
Reload with: exec zsh
EOF
}

for arg in "$@"; do
  case "$arg" in
    --dry-run) dry_run=1 ;;
    -h|--help) usage; exit 0 ;;
    *) echo "unknown argument: $arg" >&2; usage >&2; exit 2 ;;
  esac
done

link() {
  local src="$1" dst="$2"
  if [[ -L "$dst" && "$(readlink -f "$dst")" == "$(readlink -f "$src")" ]]; then
    echo "ok    $dst already points here"
    return
  fi
  if [[ -e "$dst" && ! -L "$dst" ]]; then
    if (( dry_run )); then
      echo "would back up $dst -> $backup/"
    else
      mkdir -p "$backup"
      mv "$dst" "$backup/"
      echo "saved $dst -> $backup/"
    fi
  fi
  if (( dry_run )); then
    echo "would link $dst -> $src"
  else
    ln -sfn "$src" "$dst"
    echo "link  $dst -> $src"
  fi
}

link "$repo/zsh/.zshrc" "$HOME/.zshrc"

if (( dry_run )); then
  echo "(dry run, nothing changed)"
else
  echo
  echo "reload the shell with:  exec zsh"
  echo "roll back with:         mv $backup/.zshrc ~/.zshrc"
fi
