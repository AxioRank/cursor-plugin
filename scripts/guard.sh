#!/usr/bin/env sh
# AxioRank coding-guard shim for the Cursor plugin.
#
# Cursor invokes this on each tool-call lifecycle event and pipes the event JSON
# on stdin. We hand it to the AxioRank guard with --agent cursor; the guard scores
# the action with the bundled @axiorank/detectors engine and writes the permission
# verdict ({ "permission": "allow" | "deny" | "ask" }) to stdout. The guard reads
# Cursor's hook_event_name from the payload, so no --event flag is needed.
#
# Prefer the vendored binary (offline, zero deps, just needs node); fall back to the
# published npm package if it is missing. Fail-open: any error exits 0 so a hiccup
# never wedges the editor.
DIR="$(cd "$(dirname "$0")/.." && pwd)"
if [ -f "$DIR/bin/guard.mjs" ]; then
  exec node "$DIR/bin/guard.mjs" --agent cursor
fi
exec npx -y @axiorank/coding-guard --agent cursor
