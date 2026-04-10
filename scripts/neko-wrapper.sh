#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="${NEKO_REPO_DIR:-$HOME/Code/neko}"
CONFIG_DIR="${NEKO_CONFIG_DIR:-$HOME/.config/neko}"
RELEASE_BIN="$REPO_DIR/target/release/aichat"
DEBUG_BIN="$REPO_DIR/target/debug/aichat"

if [[ -x "$RELEASE_BIN" ]]; then
  BIN="$RELEASE_BIN"
elif [[ -x "$DEBUG_BIN" ]]; then
  BIN="$DEBUG_BIN"
else
  echo "Neko binary not built yet. Run: cargo build --manifest-path '$REPO_DIR/Cargo.toml'" >&2
  exit 1
fi

mkdir -p "$CONFIG_DIR"
export AICHAT_CONFIG_DIR="$CONFIG_DIR"

exec "$BIN" --agent neko "$@"
