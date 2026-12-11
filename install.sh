#!/usr/bin/env bash
# ATYRO CLOUD installer bootstrap — downloads and starts the unified menu.
set -Eeuo pipefail
REPO='Tanveer9830/Atyrocloude-theam-petro-pannal'
BRANCH='main'
URL="https://raw.githubusercontent.com/${REPO}/${BRANCH}/installer/atyro-installer.sh"
TMP_FILE="$(mktemp)"
trap 'rm -f "$TMP_FILE"' EXIT
if ! command -v curl >/dev/null 2>&1; then
  echo "Error: curl is required. Install curl and retry." >&2
  exit 1
fi
echo "Downloading the latest ATYRO CLOUD installer..."
curl --fail --silent --show-error --location "$URL" --output "$TMP_FILE"
bash "$TMP_FILE"
