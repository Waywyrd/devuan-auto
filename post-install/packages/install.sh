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



echo "Installing zk CLI..."

TEMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TEMP_DIR"' EXIT

curl -fsSL https://github.com/zk-org/zk/releases/download/v0.15.1/zk-v0.15.1-linux-amd64.tar.gz \
    | tar -xz -C "$TEMP_DIR"

ZK_BINARY="$(find "$TEMP_DIR" -type f -name zk -print -quit)"

if [[ -z "$ZK_BINARY" ]]; then
    echo "zk executable not found."
    exit 1
fi

install -m 755 "$ZK_BINARY" /usr/local/bin/zk

/usr/local/bin/zk --version

echo "Package installation complete."