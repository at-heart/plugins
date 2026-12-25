# At Heart plugins

The At Heart plugin for Claude and ChatGPT, in [`at-heart/`](at-heart/README.md). One folder serves both: `.claude-plugin/plugin.json` and `.mcp.json` are what Claude reads, the root `plugin.json` and `mcp.json` what ChatGPT and Codex read, and the skill, the README, the license and the icon are shared.

## Install it from this repository

In Claude Code:

```
/plugin marketplace add at-heart/plugins
/plugin install atheart@at-heart
```

In claude.ai, add the repository under **Add > Add marketplace** on [your plugins](https://claude.ai/customize/plugins/yours). For Codex:

```
codex plugin marketplace add at-heart/plugins
```

## Release

1. Raise `version` in both `at-heart/.claude-plugin/plugin.json` and `at-heart/plugin.json`.
2. Run `scripts/check-manifests.sh`, which CI runs too.
3. Merge to `main`: Anthropic's directory picks the commit up by itself.
4. Run `scripts/build-chatgpt-zip.sh` and upload `dist/atheart-<version>.zip` in OpenAI's plugin dashboard.

No credentials belong in this repository: the server signs people in with OAuth.
