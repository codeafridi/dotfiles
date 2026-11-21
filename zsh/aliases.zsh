# Short commands for the things typed every day.

alias ll='ls -lh'
alias la='ls -lAh'
alias lt='ls -lht | head -20'
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'

# git
alias gs='git status --short --branch'
alias gd='git diff'
alias gds='git diff --stat'
alias ga='git add'
alias gaa='git add -A'
alias gc='git commit'
alias gcm='git commit -m'
alias gp='git push'
alias gl='git log --oneline --graph --decorate -20'
alias gb='git branch -vv'
alias gco='git checkout'
alias gsw='git switch'
alias grb='git rebase'
alias gst='git stash'
alias gstp='git stash pop'

# go
alias gt='go test ./...'
alias gv='go vet ./...'
alias gbld='go build ./...'

# docker
alias dps='docker ps --format "table {{.Names}}\t{{.Image}}\t{{.Status}}\t{{.Ports}}"'
alias dlog='docker logs -f --tail 100'

# misc
alias ports='ss -tulpn'
alias df='df -h'
alias du='du -sh * | sort -h'
