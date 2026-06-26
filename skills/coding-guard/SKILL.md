---
name: AxioRank coding guard
description: How AxioRank governs this Cursor session, what it blocks, the env vars that turn on central reporting, and how to verify a Coding Session Seal offline.
---

# AxioRank coding guard

AxioRank governs the coding agent's actions in this workspace through Cursor hooks.
On every `beforeShellExecution`, `beforeMCPExecution`, and `beforeReadFile`, the
action is scored locally by the AxioRank detection engine and a high-risk action is
denied or held. It is the same engine the hosted AxioRank gateway runs.

## What it blocks
- **Destructive commands**: `rm -rf`, `git push --force`, `DROP TABLE`, `curl ... | sh`.
- **Secret exfiltration**: a command or file write that ships an API key, a token, or `.env`.
- **Prompt-injected tool results**: a poisoned MCP reply or fetched page steering the agent.
- **Risky egress**: unexpected outbound to suspicious destinations.

A block is returned to Cursor as `{ "permission": "deny", "userMessage": "...", "agentMessage": "..." }`.
The reason names the detector categories that fired. Do not work around a block.

## Free vs. paid
- **Local blocking** is free, needs no account, and works offline.
- **Central audit** (sessions visible at https://app.axiorank.com/coding-sessions) turns
  on when `AXIORANK_API_KEY` is set; it counts against the workspace's normal event quota.
- **The Coding Session Seal** (a signed, offline-verifiable proof of the session) is a
  Team-plan feature.

## Environment variables
- `AXIORANK_API_KEY` — enable central reporting + session sealing. Unset = local-only.
- `AXIORANK_BASE_URL` — default `https://app.axiorank.com`.
- `AXIORANK_CODING_GUARD_TIMEOUT_MS` — central-call timeout (default 2500; fails open).
- `AXIORANK_CODING_GUARD_DISABLE_REMOTE` — force local-only even with a key set.

## Verify a seal offline
At the end of a governed session a seal lands in `.axiorank/session-<id>.seal.json`.
Verify it against AxioRank's published key with no trust in AxioRank:

```bash
npx -y @axiorank/audit-verify coding-seal .axiorank/session-*.seal.json
```

Use the `/verify-seal` command to do this and report the result.
