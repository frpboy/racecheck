# racecheck

Race public HTTP/HTTPS endpoints in parallel and report the fastest healthy one.

![racecheck terminal card](docs/racecheck-card.png)

Built in [Blood](https://github.com/anomalyco/blood), the agent-first systems language from Anomaly, the team behind OpenCode. racecheck is a small, real tool that shows what Blood is built for: explicit effects, deterministic tests with fake services, structured concurrency with timeouts, property tests, and a fast check/test loop.

## Example

```text
$ racecheck https://api-mumbai.example.com/health \
            https://api-singapore.example.com/health \
            https://api-frankfurt.example.com/health \
            --timeout 2000

winner   https://api-singapore.example.com/health  200  84 ms
ok       https://api-mumbai.example.com/health     200  131 ms
failed   https://api-frankfurt.example.com/health  -    2000 ms  timed out

use: https://api-singapore.example.com/health
```

Healthy means an HTTP status from 200 to 399. Endpoints are probed in parallel with GET requests. Response bodies are capped at 64 KiB and never printed.

For scripts:

```sh
racecheck --json https://a.example.com/health https://b.example.com/health
```

```json
{"winner":"https://a.example.com/health","results":[{"url":"https://a.example.com/health","ok":true,"status":200,"latency_ms":84,"error":""}]}
```

Exit codes: `0` winner found, `1` every endpoint failed, `2` usage error.

## Install and run

Blood is early pre-alpha. Install it first:

```sh
curl -fsSL https://blood-lang.org/install.sh | sh
export PATH="$HOME/.blood/bin:$PATH"
```

Then, in this repository:

```sh
blood test
blood check
blood lint
blood build racecheck.main -o ./racecheck
./racecheck --help
```

Or run without building a binary:

```sh
blood run -- https://example.com https://example.org
```

## Options

```text
racecheck [--timeout MS] [--json] URL [URL ...]

  --timeout MS    Per-endpoint timeout, 100 to 30000 ms (default 2000)
  --json          Print a JSON report for scripts
  --allow-http    Allow plain http:// endpoints (default: HTTPS only)
  --allow-private Allow localhost and private IP endpoints
  --help          Show help
  --version       Show the version
```

At most 20 endpoints per run.

## Safety defaults

racecheck is fail-closed by default, using Blood's HTTP client policy:

- HTTPS only unless you pass `--allow-http`.
- Localhost and private IP addresses are blocked unless you pass `--allow-private`. Use that flag for local development servers you own.
- URLs with credentials are rejected. Do not pass API keys or secrets in URLs.
- No request body, no custom headers, no auth, no load testing, no monitoring.

Blood's cryptography and TLS are unaudited and Blood itself is early pre-alpha with no backward compatibility before 1.0. Use racecheck as a developer utility for public health endpoints, not as a production dependency.

## Why Blood

The core code declares the services it needs:

```blood
pub fn probe(url: str, timeout_ms: u64) -> ProbeResult needs { http.Client }
```

In tests, the live client is replaced with Blood's stub client, so the probe test runs with no network. A deterministic task test proves the faster replica wins without real sleeping. A property test generates endpoint latencies and statuses and checks that the winner is always the fastest healthy endpoint.

Parallel probing uses Blood's structured concurrency. Slow endpoints hit the per-endpoint timeout and are reported as failures instead of hanging the tool.

## Verified locally

Against a local test server with a fast endpoint, a 400 ms endpoint and a 404 endpoint:

```text
winner   http://127.0.0.1:18765/health   200  4 ms
ok       http://127.0.0.1:18765/slow     200  404 ms
failed   http://127.0.0.1:18765/missing  404  5 ms

use: http://127.0.0.1:18765/health
```

## Roadmap

- Browser companion page: probing from the visitor's own browser, with CORS-opaque results labelled honestly as reachable with status hidden. No public server-side arbitrary-URL probing, because that is an SSRF and abuse surface.
- GitHub Release binaries once Blood's release tooling settles.

## License

Apache-2.0. See `LICENSE`.
