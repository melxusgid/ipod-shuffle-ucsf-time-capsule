#!/usr/bin/env bash
set -euo pipefail

EXPECTED_SHA="cd7c5c82607ea0718b11e34cab567019bc0f692d5857c3c112ac5984d709c2b8"
EXPECTED_SIZE="1015021568"

if [ "$#" -ne 1 ]; then
  echo "Usage: $0 /path/to/ipod-shuffle-ucsf-20260718.raw.img" >&2
  exit 2
fi

IMAGE="$1"
if [ ! -f "$IMAGE" ]; then
  echo "Missing file: $IMAGE" >&2
  exit 2
fi

ACTUAL_SIZE=$(stat -f '%z' "$IMAGE" 2>/dev/null || stat -c '%s' "$IMAGE")
if [ "$ACTUAL_SIZE" != "$EXPECTED_SIZE" ]; then
  echo "Size mismatch: expected $EXPECTED_SIZE, got $ACTUAL_SIZE" >&2
  exit 1
fi

ACTUAL_SHA=$(shasum -a 256 "$IMAGE" | awk '{print $1}')
if [ "$ACTUAL_SHA" != "$EXPECTED_SHA" ]; then
  echo "SHA-256 mismatch:" >&2
  echo "  expected $EXPECTED_SHA" >&2
  echo "  actual   $ACTUAL_SHA" >&2
  exit 1
fi

echo "OK: image matches expected size and SHA-256"
