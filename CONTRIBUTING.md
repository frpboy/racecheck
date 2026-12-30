# Contributing

racecheck is a small Blood package. Keep it small, honest and fail-closed.

## Develop

```sh
curl -fsSL https://blood-lang.org/install.sh | sh
export PATH="$HOME/.blood/bin:$PATH"
blood test
blood check
blood lint
blood build racecheck.main -o ./racecheck
```

All three gates must pass: test, check and lint with zero findings.

## Rules

- No public server-side arbitrary-URL probing. The browser companion probes from the visitor's browser only.
- HTTPS only and private IPs blocked by default. New network power needs an explicit flag.
- Never print header values, credentials or response bodies.
- Tests must not touch the real network. Use Blood's stub HTTP client and deterministic tasks.
- Blood is early pre-alpha. Say so wherever a user might rely on this in production.
