# Security

racecheck probes endpoints you give it. It is built to be fail-closed:

- HTTPS only by default, plain HTTP needs `--allow-http`.
- Localhost and private IPs are blocked by default, `--allow-private` opts in.
- URLs with credentials are rejected.
- At most 20 endpoints, 10 headers, response bodies capped at 64 KiB and never printed.
- Header values are sent to every endpoint you list and never printed. Do not put secrets in shell history.
- Framing headers such as Host and Content-Length cannot be overridden.

Blood itself is early pre-alpha. Since v0.2.1 racecheck validates TLS certificates through the aws-lc backed layer on Blood 0.0.28, but do not use racecheck as a production dependency or send it secrets.

Report a security issue through GitHub Issues on this repository, without including secrets or private endpoint details.
