#!/usr/bin/env bash
set -euo pipefail

BACKUP="$HOME/.dotfiles.bak"
mkdir -p "$BACKUP"

DOTS=".zshrc .condarc .gitconfig .vimrc"
HERE="$(cd "$(dirname "$0")" && pwd)"

for d in $DOTS; do
    if [[ -e "$HOME/$d" && ! -L "$HOME/$d" ]]; then
        echo "backing up $HOME/$d -> $BACKUP/$d"
        mv "$HOME/$d" "$BACKUP/$d"
    fi
    ln -sf "$HERE/${d}.template" "$HOME/$d"
    echo "linked $HOME/$d"
done

echo "done. set git user.name and user.email in ~/.gitconfig before committing."
