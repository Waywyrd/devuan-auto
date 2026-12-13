#!/bin/bash
set -euo pipefail

echo "Installing security and recovery packages..."

apt-get update

apt-get install -y \
    nftables \
    apparmor \
    smartmontools \
    restic \
    git

echo "Installing terminal packages..."

apt-get install -y \
    kitty \
    tmux \
    neovim \
    ranger \
    newsboat \
    tintin++

echo "Installing utilities..."

apt-get install -y \
    fzf \
    ripgrep \
    fd-find \
    jq \
    rsync \
    btop \
    curl

echo "Package installation complete."