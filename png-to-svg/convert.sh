#!/usr/bin/env bash
# Converts PNGs to SVG (potrace) — skips files that already have an SVG.
# Usage: convert.sh [folder]  (defaults to current directory)

set -euo pipefail

FOLDER="${1:-.}"

if ! command -v potrace &>/dev/null; then
  echo "potrace not found. Installing via brew..."
  brew install potrace imagemagick
fi

found=0
for png in "$FOLDER"/*.png; do
  [ -f "$png" ] || continue
  svg="${png%.png}.svg"
  if [ -f "$svg" ]; then
    echo "Skipping (SVG exists): $(basename "$png")"
    continue
  fi
  echo "Converting: $(basename "$png")"
  bmp="${png%.png}.bmp"
  magick "$png" "$bmp"
  potrace -s -o "$svg" "$bmp"
  rm "$bmp"
  found=$((found + 1))
done

echo "Done. $found file(s) converted."
