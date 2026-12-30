# Changelog

## v0.2.0 - 2026-12-30

Feature-complete CLI release.

- `--rounds` with median, min and max latency and success counts.
- `--retries` and `--interval` for flaky endpoints.
- `--method HEAD` for lightweight probes.
- `--expect` healthy status lists and ranges, for example `200,204` or `200-299`.
- `--header` repeatable custom headers and `--user-agent`, values never printed, framing headers blocked.
- `--config` endpoint files, one URL per line with `#` comments.
- `--csv` and `--quiet` output modes alongside table and JSON.
- JSON results now include min_ms, max_ms, successes and attempts.
- `install.sh` with SHA256 verification, example endpoint file, CI workflow, contributing and security docs.
- 14 tests, check and lint clean.

## v0.1.0 - 2026-12-30

First release.

- Parallel GET probing of public HTTP/HTTPS endpoints with per-endpoint timeout.
- Ranking by healthy status first, then latency, with table and JSON output.
- Exit codes for scripts: 0 winner, 1 all failed, 2 usage error.
- Fail-closed defaults: HTTPS only, private IPs blocked, credentials in URLs rejected.
- Explicit `--allow-http` and `--allow-private` flags for local development.
- Deterministic tests: stub HTTP client, deterministic race, property test for winner selection.
- Browser companion at https://racecheck.frpboy.in with browser-side probing and honest CORS labelling.
