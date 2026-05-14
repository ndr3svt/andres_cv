#!/usr/bin/env sh
set -e
ROOT="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)"
mkdir -p "$ROOT/web"
cp "$ROOT/index.html" "$ROOT/web/index.html"
exec wooven-publish "$ROOT/web" "$@"
