#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BIN_DIR="$HOME/.local/bin"

mkdir -p "$BIN_DIR"

chmod +x "$PROJECT_DIR/scripts/focus-mode"
ln -sfn "$PROJECT_DIR/scripts/focus-mode" "$BIN_DIR/focus-mode"

echo "Installed focus-mode:"
echo "$BIN_DIR/focus-mode -> $PROJECT_DIR/scripts/focus-mode"
echo
echo "Make sure ~/.local/bin is in your PATH."
