#!/usr/bin/env bash
set -euo pipefail

echo "[*] Stowing dotfiles..."

cd "$(dirname "$0")"

backup() {
    local file="$1"
    if [ -e "$HOME/$file" ] && [ ! -L "$HOME/$file" ]; then
        mv "$HOME/$file" "$HOME/$file.bak.$(date +%s)"
    fi
}

backup ".bashrc"
backup ".bash_aliases"

mkdir -p "$HOME/.config"

stow bash nvim starship
