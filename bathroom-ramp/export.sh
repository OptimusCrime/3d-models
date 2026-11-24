#!/usr/bin/env bash
# Exports every printable part of the bathroom ramp as an STL file in print/.
# Usage: ./export.sh
set -euo pipefail

cd "$(dirname "$0")"
MODEL=bathroom-ramp.scad
OUT=print

# Find OpenSCAD (Homebrew/PATH first, then the macOS app).
if command -v openscad >/dev/null 2>&1; then
  OPENSCAD=openscad
elif [ -x /Applications/OpenSCAD.app/Contents/MacOS/OpenSCAD ]; then
  OPENSCAD=/Applications/OpenSCAD.app/Contents/MacOS/OpenSCAD
else
  echo "OpenSCAD not found. Install it from https://openscad.org" >&2
  exit 1
fi

mkdir -p "$OUT"

# Ask the model how many segments it is split into (depends on width and print bed).
# (Not -q here: it also silences the echo output we need.)
TMP_DIR=$(mktemp -d)
ECHO_FILE="$TMP_DIR/model.echo"
"$OPENSCAD" -o "$ECHO_FILE" -D 'part="none"' "$MODEL" 2>/dev/null
SEGMENTS=$(sed -n 's/.*Segments: \([0-9]*\) x.*/\1/p' "$ECHO_FILE")
rm -rf "$TMP_DIR"
if [ -z "$SEGMENTS" ]; then
  echo "Could not read the number of segments from the model." >&2
  exit 1
fi

# Remove old segment files, in case the number of segments has changed.
rm -f "$OUT"/segment_*.stl

export_part() { # <output file> <OpenSCAD -D overrides...>
  local file=$1; shift
  echo "Exporting $file"
  "$OPENSCAD" -q -o "$OUT/$file" "$@" "$MODEL"
}

for i in $(seq 1 "$SEGMENTS"); do
  export_part "segment_$i.stl" -D 'part="segment"' -D "segment_number=$i"
done
export_part clamp_right.stl -D 'part="clamp_right"'
export_part clamp_left.stl  -D 'part="clamp_left"'

echo "Done: $SEGMENTS segments and 2 clamps in $OUT/"
