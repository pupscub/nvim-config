#!/usr/bin/env bash

set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET="${XDG_CONFIG_HOME:-$HOME/.config}/nvim"
TARGET_PARENT="$(dirname "$TARGET")"
TIMESTAMP="$(date +%Y%m%d-%H%M%S)"

mkdir -p "$TARGET_PARENT"

if [ -L "$TARGET" ] && [ "$(readlink "$TARGET")" = "$REPO_DIR" ]; then
  echo "nvim config already points to $REPO_DIR"
  exit 0
fi

if [ -e "$TARGET" ] || [ -L "$TARGET" ]; then
  BACKUP_PATH="${TARGET}.backup-${TIMESTAMP}"
  mv "$TARGET" "$BACKUP_PATH"
  echo "Backed up existing config to $BACKUP_PATH"
fi

ln -s "$REPO_DIR" "$TARGET"
echo "Linked $TARGET -> $REPO_DIR"
