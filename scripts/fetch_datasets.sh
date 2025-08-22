#!/usr/bin/env bash
set -euo pipefail

# Download a small curated set of offline RL datasets into ./datasets
# Requires: Python 3.9+, pip; will use user-site installs to avoid system changes.

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
DEST_DIR="$ROOT_DIR/datasets"
export MINARI_DATASETS_PATH="$DEST_DIR"

echo "[info] Destination: $DEST_DIR"
mkdir -p "$DEST_DIR"

PY=python3

echo "[info] Ensuring minari + huggingface_hub are installed in user site..."
$PY -m pip install --user --break-system-packages -q minari huggingface_hub

MINARI_BIN="$HOME/.local/bin/minari"
if [ ! -x "$MINARI_BIN" ]; then
  echo "[error] Could not find minari CLI at $MINARI_BIN. Ensure ~/.local/bin is on PATH." >&2
  exit 1
fi

download() {
  local ds="$1"
  echo "[info] Downloading $ds ..."
  "$MINARI_BIN" download "$ds"
}

# Curated small datasets
download D4RL/minigrid/fourrooms-v0
download D4RL/pointmaze/umaze-v2

echo "[done] Datasets downloaded into $DEST_DIR"

