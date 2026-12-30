# Changelog

## v0.1.0 - 2026-12-30

First release.

- Parallel GET probing of public HTTP/HTTPS endpoints with per-endpoint timeout.
- Ranking by healthy status first, then latency, with table and JSON output.
- Exit codes for scripts: 0 winner, 1 all failed, 2 usage error.
- Fail-closed defaults: HTTPS only, private IPs blocked, credentials in URLs rejected.
- Explicit `--allow-http` and `--allow-private` flags for local development.
- Deterministic tests: stub HTTP client, deterministic race, property test for winner selection.
- Browser companion at https://racecheck.frpboy.in with browser-side probing and honest CORS labelling.
