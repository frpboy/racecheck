# Changelog

## v0.2.1 - 2027-01-01

Blood 0.0.28 maintenance release.

- Moved to Blood 0.0.28 with certificate-validating TLS through the aws-lc backed layer, replacing the removed unaudited native TLS path.
- CI pins Blood 0.0.28 so compiler changes cannot silently break the suite.
- Web companion and social card rethemed to the Blood look: near-black, blood red, square corners, monospace.
- Documentation updated: TLS wording now matches the validating layer, Blood pre-alpha warning kept.
- 14 tests, check and lint clean on Blood 0.0.28.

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
