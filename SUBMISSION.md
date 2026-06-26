# Submitting the AxioRank plugin to the Cursor registry

The plugin works immediately when added by path or git. To list it in the official
[Cursor plugins registry](https://github.com/cursor/plugins) (one-click install for
everyone), open a pull request against that repo.

## Steps

1. **Fork** `github.com/cursor/plugins`.
2. **Copy this plugin** in as a top-level directory named `axiorank/`:
   - `axiorank/.cursor-plugin/plugin.json`
   - `axiorank/hooks/hooks.json`, `axiorank/scripts/guard.sh`, `axiorank/bin/guard.mjs`
   - `axiorank/mcp.json`
   - `axiorank/rules/`, `axiorank/commands/`, `axiorank/skills/`
   - `axiorank/assets/logo.svg`, `axiorank/README.md`, `axiorank/CHANGELOG.md`, `axiorank/LICENSE`
   (Drop this `SUBMISSION.md` and the dev-only `scripts/sync-binary.mjs` from the submitted copy.)
3. **Register it** in the registry's root `.cursor-plugin/marketplace.json` by adding:
   ```json
   {
     "name": "axiorank",
     "source": "./axiorank",
     "description": "Block destructive commands, secret exfiltration, and prompt-injected tool results in Cursor, locally and offline, then mint a signed Coding Session Seal."
   }
   ```
4. **Validate** with the template's checker if available:
   ```bash
   node scripts/validate-template.mjs
   ```
   And confirm `bin/guard.mjs` is committed and executable, and `scripts/guard.sh` is `chmod +x`.
5. **Open the PR**, following any contribution guidelines in the registry README.

## Keeping the vendored binary current

`bin/guard.mjs` is built from `@axiorank/coding-guard`. On each release, rebuild that
package and run `node scripts/sync-binary.mjs`, then commit the updated binary and bump
the plugin `version` in `.cursor-plugin/plugin.json` + the CHANGELOG.

## Notes for reviewers

- Local blocking sends nothing off the machine and needs no account; only the optional
  central audit (gated by `AXIORANK_API_KEY`) makes network calls, and it is fail-open.
- `bin/guard.mjs` is a single self-contained ESM file (the AxioRank detection engine is
  bundled). It has no runtime dependencies and runs on `node`.
