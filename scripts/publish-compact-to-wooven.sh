#!/usr/bin/env sh
set -e
ROOT="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)"
mkdir -p "$ROOT/web-compact"
cp "$ROOT/compact/index.html" "$ROOT/web-compact/index.html"
exec wooven-publish "$ROOT/web-compact" "$@"
