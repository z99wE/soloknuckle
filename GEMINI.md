# Soloknuckle MCP Extension

Soloknuckle provides local, deterministic production hygiene tools via MCP (`soloknuckle-mcp`):

- `soloknuckle_check` — Run pre-flight checks (lint, typecheck, tests, secret scan).
- `soloknuckle_secrets` — Scan git diffs for leaked API keys, tokens, and PII.
- `soloknuckle_intercept` — Check shell commands against the destructive-command firewall before execution.
- `soloknuckle_score` — Evaluate 7-domain production readiness score.
- `soloknuckle_flag_set` — Update feature flags in `flags.json`.
