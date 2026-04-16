#!/usr/bin/env bash
set -euo pipefail

./bootstrap.sh
./stow.sh

echo "[✓] Setup complete. Restart your shell or run: source ~/.bashrc"
