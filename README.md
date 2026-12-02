# dotfiles

A small zsh setup with no framework: two files, no plugin manager, no
background daemon. It is here mostly so a new machine (or a server) can be set
up in one command and behave the same as this laptop.

```
~/jobwatch  on main ✗                                      14:03
❯
```

The prompt is two lines: where you are on top, a mark to type after below. The
mark turns red when the last command failed, the branch is amber, and the
directory is bold. That is the whole design.

## Install

```sh
git clone https://github.com/codeafridi/dotfiles ~/dotfiles
~/dotfiles/install.sh --dry-run   # see what it would touch
~/dotfiles/install.sh             # backs up ~/.zshrc, then links
exec zsh
```

The installer only touches `~/.zshrc`. Anything already there is moved to
`~/.dotfiles-backup/<timestamp>/` first, so rolling back is a `mv`.

Before adopting it, try it without installing:

```sh
ZDOTDIR=~/dotfiles/zsh zsh -i
```

## What is inside

- `zsh/.zshrc` — history (shared, de-duplicated), options, completion with a
  daily cache, PATH.
- `zsh/prompt.zsh` — the two-line prompt. Two git calls per command, no async.
- `zsh/aliases.zsh` — the short ones for git, go, docker.
- `install.sh` — symlink with backups, `--dry-run` supported.

Machine-specific settings go in `zsh/local.zsh`, which is git-ignored.

## Speed

Measured on this laptop (`zsh -i -c exit`, three runs, warm cache):

```
before  0.14s  (oh-my-zsh + powerlevel10k, same machine)
after   0.07s
```

The startup cost is completion and two files. Nothing is fetched, nothing is
compiled at load time.
anyone review it

## License

MIT.
