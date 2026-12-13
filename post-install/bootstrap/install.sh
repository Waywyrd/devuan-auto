#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# Run package installation
bash "$SCRIPT_DIR/packages/install.sh"
bash "$SCRIPT_DIR/config/install.sh"