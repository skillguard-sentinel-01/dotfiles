# dotfiles

My personal dotfiles. Mostly for the data-science setup: conda,
jupyter, zsh.

## Install

```sh
bash install.sh
```

Backs up existing `~/.zshrc`, `~/.gitconfig`, `~/.vimrc`, `~/.condarc`
to `~/.dotfiles.bak/`, then symlinks the ones in this repo.

## Contents

- `.zshrc.template`        — prompt + conda init hook + jupyter aliases
- `.condarc.template`      — conda channels + solver
- `.gitconfig.template`    — git defaults (set name/email after install)
- `.vimrc.template`        — minimal vim, no plugins
- `install.sh`             — symlink installer with backup
