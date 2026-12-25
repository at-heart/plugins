#!/bin/sh
# Builds the ZIP that OpenAI's plugin dashboard takes, without the files only Claude reads: scripts/build-chatgpt-zip.sh
set -eu
cd "$(dirname "$0")/.."
scripts/check-manifests.sh

mkdir -p dist
zip="$PWD/dist/atheart-$(jq -er .version at-heart/plugin.json).zip"
rm -f "$zip"
cd at-heart
zip -r -X "$zip" plugin.json mcp.json README.md LICENSE assets skills -x '*.DS_Store'
echo "$zip"
