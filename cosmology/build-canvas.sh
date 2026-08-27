#!/bin/sh
# Body-only HTML fragments for pasting into the Canvas HTML editor.
# Math comes out as \( ... \) and \[ ... \], which Canvas MathJax renders
# and screen readers can speak.  Part B is stripped.
# Usage:  sh build-canvas.sh /path/to/outputs [outdir]
set -e
SRC="${1:-.}"; OUT="${2:-canvas}"
mkdir -p "$OUT"
for f in "$SRC"/week0*.md; do
  [ -e "$f" ] || continue
  base=$(basename "$f" .md)
  n=$(echo "$base" | sed 's/^week0*\([0-9]*\).*/\1/')
  tmp=$(mktemp)
  awk '/^#+[ ]*[Pp][Aa][Rr][Tt][ ]*B/{exit} {print}' "$f" \
    | sed '/^#*[ ]*[Pp][Aa][Rr][Tt][ ]*A/d' > "$tmp"
  pandoc "$tmp" \
    -f markdown+tex_math_dollars+raw_html+pipe_tables \
    -t html5 --mathjax \
    -o "$OUT/week$(printf '%02d' "$n").canvas.html"
  rm -f "$tmp"
  echo "built $OUT/week$(printf '%02d' "$n").canvas.html"
done
