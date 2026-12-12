#!/usr/bin/env sh
# Copy @aivis/ui-tokens (dist CSS + self-hosted Pretendard) into the static dashboard folder.
# No bundler here, so public/ links these files directly: /vendor/ui-tokens/{dist,fonts}/...
# Usage: scripts/sync-tokens.sh [dest]   (default: public/vendor/ui-tokens)
set -eu
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SRC="$ROOT/node_modules/@aivis/ui-tokens"
DEST="${1:-$ROOT/public/vendor/ui-tokens}"
if [ ! -d "$SRC/dist" ]; then
  echo "sync-tokens: $SRC not found — run npm install first" >&2
  exit 1
fi
rm -rf "$DEST"
mkdir -p "$DEST"
cp -R "$SRC/dist" "$SRC/fonts" "$DEST/"
echo "sync-tokens: $(node -p "require('$SRC/package.json').version") -> $DEST"
