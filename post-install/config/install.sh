#!/bin/bash
set -euo pipefail

CONFIG_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_DIR="$CONFIG_DIR/nvim"

if [[ $EUID -ne 0 ]]; then
    echo "This script must run as root."
    exit 1
fi

if [[ ! -d "$SOURCE_DIR" ]]; then
    echo "Neovim configuration not found: $SOURCE_DIR"
    exit 1
fi

SUDO_USERS="$(getent group sudo | cut -d: -f4)"

if [[ -z "$SUDO_USERS" ]]; then
    echo "No users found in the sudo group."
    exit 1
fi

while IFS= read -r username; do
    [[ -n "$username" ]] || continue

    PASSWD_ENTRY="$(getent passwd "$username")"

    if [[ -z "$PASSWD_ENTRY" ]]; then
        echo "User not found: $username"
        exit 1
    fi

    IFS=: read -r _ _ uid _ _ home _ <<< "$PASSWD_ENTRY"

    # Skip system accounts
    if [[ "$uid" -lt 1000 || ! "$home" == /home/* ]]; then
        continue
    fi

    GROUP="$(id -gn "$username")"
    DEST="$home/.config/nvim"

    echo "Installing Neovim configuration for $username..."

    install -d -o "$username" -g "$GROUP" "$DEST"

    cp -a "$SOURCE_DIR/." "$DEST/"

    chown -R "$username:$GROUP" "$DEST"

done < <(printf '%s\n' "$SUDO_USERS" | tr ',' '\n')

echo "Neovim configuration deployment completed."
