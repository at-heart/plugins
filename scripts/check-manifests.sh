#!/bin/sh
# Fails when the Claude and the Agent Plugins manifests disagree: scripts/check-manifests.sh
set -eu
cd "$(dirname "$0")/../at-heart"

compare() {
  if [ "$2" != "$3" ]; then
    echo "$1 differs: '$2' in the Claude format, '$3' in the Agent Plugins format" >&2
    exit 1
  fi
}

compare name "$(jq -er .name .claude-plugin/plugin.json)" "$(jq -er .name plugin.json)"
compare version "$(jq -er .version .claude-plugin/plugin.json)" "$(jq -er .version plugin.json)"
compare "server URL" "$(jq -er '.mcpServers | to_entries[0].value.url' .mcp.json)" "$(jq -er '.mcpServers | to_entries[0].value.url' mcp.json)"
echo "name, version and server URL match in both formats"
