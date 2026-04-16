#!/usr/bin/env bash
set -euo pipefail

echo "[*] Ensuring sudo exists (if running this in a container)..."
if ! command -v sudo >/dev/null 2>&1; then
    apt update && apt install -y sudo
fi

echo "[*] Updating system..."
sudo apt update
sudo apt upgrade -y

echo "[*] Installing dependencies..."
sudo apt install -y \
    curl \
    net-tools \
    gcc \
    make \
    git \
    stow \
    ripgrep \
    htop \
    tar \
    lazygit \
    unzip \
    fontconfig

echo "[*] Installing Hack Nerd Font..."
FONT_DIR="$HOME/.local/share/fonts"

# Check if the Hack font directory already exists to prevent re-downloading
if [ ! -d "$FONT_DIR/Hack" ]; then
    mkdir -p "$FONT_DIR/Hack"
    
    # Download the latest Hack zip from the Nerd Fonts repo
    curl -LO https://github.com/ryanoasis/nerd-fonts/releases/latest/download/Hack.zip
    
    # Extract into the fonts directory and remove the zip
    unzip -q Hack.zip -d "$FONT_DIR/Hack"
    rm Hack.zip

    # Update the font cache so the system recognizes the new fonts immediately
    if command -v fc-cache >/dev/null 2>&1; then
        echo "Updating font cache..."
        fc-cache -f "$FONT_DIR"
    else
        echo "fc-cache not found. Skipping font cache update."
    fi
else
    echo "Hack Nerd Font already installed."
fi


echo "[*] Installing Neovim..."
if ! command -v nvim >/dev/null 2>&1; then
    curl -LO https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz
    sudo rm -rf /opt/nvim-linux-x86_64
    sudo tar -C /opt -xzf nvim-linux-x86_64.tar.gz
    sudo ln -sf /opt/nvim-linux-x86_64/bin/nvim /usr/local/bin/nvim
    rm nvim-linux-x86_64.tar.gz
fi


echo "[*] Installing NVM and Node..."
export NVM_DIR="$HOME/.nvm"
if [ ! -d "$NVM_DIR" ]; then
    curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.4/install.sh | bash
fi

if [ -s "$NVM_DIR/nvm.sh" ]; then
    . "$NVM_DIR/nvm.sh"
fi

nvm install 20
nvm alias default 20

echo "[*] Installing Starship..."
if ! command -v starship >/dev/null 2>&1; then
    curl -sS https://starship.rs/install.sh | sh -s -- -y
fi

