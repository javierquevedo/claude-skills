---
name: png-to-svg
description: Use when the user wants to convert PNG images to SVG, batch convert a folder of PNGs, or asks why some images are missing their SVG counterpart. Handles silhouettes and high-contrast images. Skips files that already have an SVG.
---

# PNG to SVG Conversion

## Overview

Converts PNG images to clean vector SVGs using `potrace` — best for silhouettes and high-contrast images. Always skips PNGs that already have a matching SVG.

## When to Use

- User adds new PNGs to a folder and wants SVGs generated
- User asks to "convert images to SVG"
- A folder has mixed PNGs and SVGs and needs the gaps filled

## Quick Steps

1. **Run the script** (auto-installs `potrace` if missing):
   ```bash
   ~/.claude/skills/png-to-svg/convert.sh [folder]
   ```
   Omit folder to use current directory.

2. **Scale SVGs down if needed** (e.g. 50%):
   ```python
   import re, glob
   for path in glob.glob("folder/*.svg"):
       content = open(path).read()
       def half(m): return f'{float(m.group(1))/2:.6f}{m.group(2)}'
       content = re.sub(r'(?<=width=")([\d.]+)(pt)(?=")', half, content)
       content = re.sub(r'(?<=height=")([\d.]+)(pt)(?=")', half, content)
       open(path, "w").write(content)
   ```

## What the Script Does

- Checks for `potrace` (installs via `brew` if missing)
- Iterates all `*.png` in the folder
- Skips any PNG that already has a `.svg` counterpart
- Converts via: PNG → BMP (magick) → SVG (potrace) → cleans up BMP

## User's Project

- Silhouette folder: `/Users/senc/Documents/LuminaStories/imagenes/siluetas/`
- SVGs are scaled to 50% width/height (viewBox stays full for crisp rendering)

## Common Mistakes

| Mistake | Fix |
|---------|-----|
| Running `convert` instead of `magick` | IMv7 deprecated `convert`; use `magick` |
| Scaling the viewBox | Only scale `width`/`height` attributes; keep `viewBox` intact |
| Re-converting existing SVGs | Script skips them automatically |
