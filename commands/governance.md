---
name: governance
description: Show how AxioRank is governing this coding session.
---

Summarize the AxioRank governance state for this workspace.

1. Confirm the guard is wired: check that `.cursor/hooks.json` or this plugin's
   `hooks/hooks.json` references `@axiorank/coding-guard` / `guard.sh`. Local blocking
   runs offline with no account.
2. Report whether central reporting is on: it is when `AXIORANK_API_KEY` is set in the
   environment. If it is set, sessions show up under Coding Sessions at
   https://app.axiorank.com/coding-sessions and are sealed at the end. If it is not
   set, the guard still blocks locally; only the central audit and the seal are off.
3. If a seal file exists under `.axiorank/`, read its `toolCallCount`, `blockedCount`,
   and `signalCategories` and report them. Offer to run `/verify-seal`.
4. Briefly state what the guard blocks: destructive commands, secret exfiltration,
   prompt-injected tool results, and risky egress. Local blocking is free; the signed
   Coding Session Seal is a Team-plan feature.
