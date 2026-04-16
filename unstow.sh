#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

echo "[*] Unstowing packages..."
stow -D bash nvim starship

echo "[*] Done."
