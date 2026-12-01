#!/usr/bin/env bash
# Render every flowchart in this folder to PNG (200 ppi) + SVG.
# Fonts (Inter, Noto Color Emoji) are picked up from ~/.local/share/fonts;
# --font-path is harmless if they are already installed system-wide.
set -euo pipefail
cd "$(dirname "$0")"

FONT_PATH="${TYPST_FONT_PATH:-$HOME/.local/share/fonts}"

for f in 01-modules 02-matrix; do
  typst compile --font-path "$FONT_PATH" --format png --ppi 200 "$f.typ" "$f.png"
  typst compile --font-path "$FONT_PATH" --format svg               "$f.typ" "$f.svg"
  echo "built $f (png + svg)"
done
