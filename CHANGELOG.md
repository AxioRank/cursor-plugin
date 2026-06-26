# Changelog

## 0.1.0

- Initial release. Governs Cursor's agent via hooks: blocks destructive commands,
  secret exfiltration, and prompt-injected tool results locally and offline.
- Registers AxioRank's remote MCP server (`mcp.json`), a governance rule, the
  `/verify-seal` and `/governance` commands, and a coding-guard skill.
- Bundles `@axiorank/coding-guard@0.1.2` at `bin/guard.mjs` (self-contained, runs on node).
