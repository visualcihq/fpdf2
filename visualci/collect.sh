#!/usr/bin/env bash
# Copies the reference PDFs under test/ and the images under docs/ into one
# folder for VisualCI: test/shapes/x.pdf becomes shapes/x.pdf, and
# docs/x.png becomes docs/x.png.
set -euo pipefail
out="${1:-visualci-out}"
rm -rf "$out"
(cd test && find . -name '*.pdf' -print0) | while IFS= read -r -d '' f; do
  mkdir -p "$out/$(dirname "$f")"
  cp "test/$f" "$out/$f"
done
(cd docs && find . -maxdepth 1 \( -name '*.png' -o -name '*.jpg' \) -print0) | while IFS= read -r -d '' f; do
  mkdir -p "$out/docs"
  cp "docs/$f" "$out/docs/$f"
done
find "$out" -type f | wc -l
