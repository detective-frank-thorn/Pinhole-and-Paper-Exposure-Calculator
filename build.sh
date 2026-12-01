#!/usr/bin/env bash
# standalone/index.html is the source of truth for the app.
#
#   ./build.sh          sync the plugin's copy, then build dist/ zips
#   ./build.sh --check  fail if the plugin's copy is out of date (no changes made)
#
# Outputs:
#   dist/paper-exposure-lab-standalone.zip
#   dist/paper-exposure-lab-plugin.zip
set -euo pipefail
cd "$(dirname "$0")"

SRC=standalone/index.html
COPY=plugin/tools/paper-exposure-lab/paper-exposure-lab.html

if [[ "${1:-}" == "--check" ]]; then
  if cmp -s "$SRC" "$COPY"; then echo "plugin copy is in sync"; exit 0; fi
  echo "plugin copy differs from $SRC — run ./build.sh"; exit 1
fi

mkdir -p "$(dirname "$COPY")"
if ! cmp -s "$SRC" "$COPY"; then cp "$SRC" "$COPY"; echo "Synced $COPY"; fi

command -v zip >/dev/null || { echo "zip is required (apt install zip / brew install zip)"; exit 1; }
rm -rf dist && mkdir -p dist
STAGE="$(mktemp -d)"; trap 'rm -rf "$STAGE"' EXIT
cp -r standalone "$STAGE/paper-exposure-lab-standalone"
cp -r plugin     "$STAGE/paper-exposure-lab-plugin"
chmod +x "$STAGE/paper-exposure-lab-standalone/install.sh"
( cd "$STAGE" \
  && zip -qr "$OLDPWD/dist/paper-exposure-lab-standalone.zip" paper-exposure-lab-standalone \
  && zip -qr "$OLDPWD/dist/paper-exposure-lab-plugin.zip"     paper-exposure-lab-plugin )
echo "Built:"; ls -1 dist
