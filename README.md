# racecheck

Race public HTTP/HTTPS endpoints in parallel and report the fastest healthy one.

![racecheck terminal card](docs/racecheck-card.png)

Blood is created and led by [Kit Langton](https://github.com/kitlangton) at [Anomaly](https://github.com/anomalyco), the team behind [OpenCode](https://opencode.ai). Project site: [blood-lang.org](https://blood-lang.org). racecheck is a small, real tool that shows what Blood is built for: explicit effects, deterministic tests with fake services, structured concurrency with timeouts, property tests, and a fast check/test loop.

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

Healthy means an HTTP status from 200 to 399, unless `--expect` says otherwise. Endpoints are probed in parallel. Response bodies are capped at 64 KiB and never printed.

For scripts:

```sh
racecheck --json https://a.example.com/health https://b.example.com/health
```

```json
{"winner":"https://a.example.com/health","results":[{"url":"https://a.example.com/health","ok":true,"status":200,"latency_ms":84,"min_ms":80,"max_ms":91,"successes":3,"attempts":3,"error":""}]}
```

Exit codes: `0` winner found, `1` every endpoint failed, `2` usage error.

## Install and run

Linux x86_64 binary from the latest GitHub Release:

```sh
curl -fsSL https://raw.githubusercontent.com/frpboy/racecheck/main/install.sh | sh
racecheck --help
```

The installer downloads the release tarball, verifies its SHA256 checksum, and installs to `~/.local/bin` by default. Set `RACECHECK_INSTALL_DIR` to change that.

Or build from source. Blood is early pre-alpha, install it first:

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
racecheck [options] URL [URL ...]
racecheck --config endpoints.txt [options]

  --timeout MS     Per-attempt timeout, 100 to 30000 ms (default 2000)
  --rounds N       Probe rounds per endpoint, 1 to 10 (default 1, median latency)
  --retries N      Extra attempts after a failed round, 0 to 5 (default 0)
  --interval MS    Wait between rounds, 0 to 5000 ms (default 0)
  --method METHOD  GET or HEAD (default GET)
  --expect LIST    Healthy statuses, for example 200,204 or 200-299
  --header H       Extra header 'Name: value', repeatable, max 10
  --user-agent UA  Set the User-Agent header
  --config FILE    Read endpoints from a file, one URL per line, # comments
  --json           Print a JSON report for scripts
  --csv            Print a CSV report for spreadsheets
  --quiet          Print only the winning URL
  --allow-http     Allow plain http:// endpoints (default: HTTPS only)
  --allow-private  Allow localhost and private IP endpoints
  --help           Show this help
  --version        Show the version
```

At most 20 endpoints per run. Ranking: healthy first, then more successful rounds, then lower median latency.

Examples:

```sh
# Three rounds, median latency, only 200 or 204 counts as healthy
racecheck --rounds 3 --expect 200,204 https://a.example.com/health https://b.example.com/health

# Endpoints from a file, winner only, for scripts
racecheck --config endpoints.txt --quiet

# HEAD probes with a custom header, CSV for a spreadsheet
racecheck --method HEAD --header 'X-Health-Check: racecheck' --csv https://a.example.com/health
```

See `examples/endpoints.txt` for the config file format.

## Safety defaults

racecheck is fail-closed by default, using Blood's HTTP client policy:

- HTTPS only unless you pass `--allow-http`.
- Localhost and private IP addresses are blocked unless you pass `--allow-private`. Use that flag for local development servers you own.
- URLs with credentials are rejected. Do not pass API keys or secrets in URLs.
- No request body, no load testing, no monitoring. Custom headers are supported for health endpoints that need them; header values are sent to every endpoint and never printed. Do not put secrets in shell history.
- Framing headers such as Host, Content-Length, Transfer-Encoding and Connection cannot be overridden.

Since v0.2.1 racecheck builds on Blood 0.0.28 and validates TLS certificates against real roots through the aws-lc backed TLS layer. Blood itself is still early pre-alpha with no backward compatibility before 1.0, so use racecheck as a developer utility for public health endpoints, not as a production dependency.

## Why Blood

The core code declares the services it needs:

```blood
pub fn probe_once(url: str, options: ProbeOptions) -> ProbeResult needs { http.Client }
```

In tests, the live client is replaced with Blood's stub client, so the probe test runs with no network. A deterministic task test proves the faster replica wins without real sleeping. A property test generates endpoint latencies and statuses and checks that the winner is always the fastest healthy endpoint.

Parallel probing uses Blood's structured concurrency. Slow endpoints hit the per-endpoint timeout and are reported as failures instead of hanging the tool.

## Verified locally

v0.2.0, against a local test server, config file plus 3 rounds:

```text
winner   http://127.0.0.1:18766/health  200  1 ms  3/3 ok  min 0  max 1
ok       http://127.0.0.1:18766/slow    200  351 ms  3/3 ok  min 351  max 352
failed   http://127.0.0.1:18766/missing 404  1 ms  0/3 ok  min 0  max 2  unexpected status 404

use: http://127.0.0.1:18766/health
```

HEAD with `--expect 204`, JSON, CSV, quiet mode, retries, custom header and User-Agent were also verified against the local server. 14 tests pass, check and lint clean.

## Read more

- [What is Blood? The agent-first language from the OpenCode team](https://frpboy.hashnode.dev/what-is-blood-the-agent-first-language-from-the-opencode-team)
- [racecheck: racing endpoints in Blood](https://frpboy.hashnode.dev/racecheck-racing-endpoints-in-blood-an-agent-first-language)

- [What is Blood? on frpboy.in](https://frpboy.in/blog/what-is-blood-agent-first-language-opencode-team)

- [racecheck build story on frpboy.in](https://frpboy.in/blog/racecheck-building-endpoint-racer-in-blood)

## Browser companion

[racecheck.frpboy.in](https://racecheck.frpboy.in) probes from the visitor's own browser, with CORS-opaque results labelled honestly as reachable with status hidden. There is deliberately no public server-side arbitrary-URL probing, because that is an SSRF and abuse surface. The CLI is the real tool.

## Roadmap

- More release targets when Blood cross-building settles.
- Timing breakdown, DNS, connect, TLS and first byte, when Blood exposes it cleanly.

## License

Apache-2.0. See `LICENSE`.
