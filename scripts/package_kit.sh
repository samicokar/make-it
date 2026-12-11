#!/usr/bin/env bash
# Package the shareable MakeIt kit/ into dist/makeit-<version>.zip (excludes .DS_Store and checks for leaks).
# Usage: bash scripts/package_kit.sh [version]
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
VERSION="${1:-$(python3 -c "import json; print(json.load(open('$ROOT/plugins/antigravity/makeit/plugin.json'))['version'])")}"
OUT_DIR="$ROOT/dist"
OUT_ZIP="$OUT_DIR/makeit-${VERSION}.zip"

# Cold privacy leak check on kit/ before zipping (allows generic /Users/<name> placeholders)
if grep -rniE "(/Users/[a-zA-Z0-9._-]+|C:\\\\Users\\\\[a-zA-Z0-9._-]+|[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,})" "$ROOT/kit" | grep -viE "(/Users/|C:\\\\Users\\\\)(<name>|example|yourname)" >/dev/null 2>&1; then
  echo "ABORTED: Possible personal info found in kit/. Fix before packaging." >&2
  exit 1
fi

mkdir -p "$OUT_DIR"
rm -f "$OUT_ZIP"

# Stage a clean copy named makeit-<version>/ inside a temp dir so unzipping creates a tidy folder
TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT
STAGE="$TMP_DIR/makeit-${VERSION}"
cp -R "$ROOT/kit" "$STAGE"
find "$STAGE" -name ".DS_Store" -delete

(cd "$TMP_DIR" && zip -rq "$OUT_ZIP" "makeit-${VERSION}")
echo "Created clean release zip: $OUT_ZIP"
