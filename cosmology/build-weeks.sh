#!/bin/sh
# Build the weekly problem pages from the markdown sources in ../../outputs.
# Part B (instructor notes) is stripped; only Part A is published.
# Usage:  sh build-weeks.sh /path/to/outputs
set -e
SRC="${1:-.}"
for f in "$SRC"/week0*.md; do
  [ -e "$f" ] || continue
  base=$(basename "$f" .md)
  n=$(echo "$base" | sed 's/^week0*\([0-9]*\).*/\1/')
  out="week$(printf '%02d' "$n").html"
  tmp=$(mktemp)
  awk '/^#+[ ]*[Pp][Aa][Rr][Tt][ ]*B/{exit} {print}' "$f" \
    | sed '/^#*[ ]*[Pp][Aa][Rr][Tt][ ]*A/d' > "$tmp"
  h1=$(head -1 "$tmp" | sed 's/^# //')
  pandoc "$tmp" \
    -f markdown+tex_math_dollars+raw_html+pipe_tables \
    -t html5 --mathjax \
    --template=template.html \
    --metadata pagetitle="$h1 · ASTRO/PHYS 545 Cosmology" \
    --metadata assignments=true \
    -o "$out"
  rm -f "$tmp"
  echo "built $out"
done
