#!/usr/bin/env bash
# Publishes a compiled .click revision to OpenStore (open-store.io)
# Usage:
#   OPENSTORE_API_KEY="<your-key>" ./scripts/publish_openstore.sh [changelog]
#   (Or store key once with 0600 permissions in ~/.config/openstore/api_key)
set -euo pipefail

PROJ="$(cd "$(dirname "$0")/.." && pwd)"
APP_ID="$(python3 -c "import json; print(json.load(open('${PROJ}/click/manifest.json'))['name'])")"
VERSION="$(python3 -c "import json; print(json.load(open('${PROJ}/click/manifest.json'))['version'])")"
ARCH="$(python3 -c "import json; print(json.load(open('${PROJ}/click/manifest.json'))['architecture'])")"
CLICK_FILE="${PROJ}/release/${APP_ID}_${VERSION}_${ARCH}.click"
KEY_FILE="${XDG_CONFIG_HOME:-${HOME}/.config}/openstore/api_key"
CHANGELOG="${1:-v1.1.1: True edge-to-edge Full-Screen mode on Ubuntu Touch/Lomiri (with F11 desktop toggle) plus full mouse and keyboard convergence support (WASD/Arrows move, smooth hover mouselook without click-drag, LMB/RMB/MMB/Wheel combat controls, and Touch HUD Auto/On/Off toggle via Tab).}"

API_KEY="${OPENSTORE_API_KEY:-}"
if [ -z "$API_KEY" ] && [ -r "$KEY_FILE" ]; then
    API_KEY="$(tr -d ' \t\r\n' < "$KEY_FILE")"
fi

if [ -z "$API_KEY" ]; then
    echo "ERROR: Set OPENSTORE_API_KEY or save it in ${KEY_FILE} (chmod 0600)." >&2
    exit 1
fi

if [ ! -f "$CLICK_FILE" ]; then
    echo "ERROR: Click file not found at $CLICK_FILE" >&2
    exit 1
fi

CURL_CMD=(curl -4 -fsSL)
if command -v devbox >/dev/null 2>&1; then
    CURL_CMD=(devbox curl -4 -fsSL)
fi

echo "Uploading $(basename "$CLICK_FILE") to OpenStore (${APP_ID} v${VERSION})..."
"${CURL_CMD[@]}" -X POST \
    "https://open-store.io/api/v4/manage/${APP_ID}/revision?apikey=${API_KEY}" \
    -F "file=@${CLICK_FILE}" \
    -F "channel=noble" \
    -F "changelog=${CHANGELOG}"
echo
echo "Upload complete! Check https://open-store.io/app/${APP_ID}"
