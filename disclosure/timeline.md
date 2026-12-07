# Disclosure timeline

All timestamps UTC. VulnCheck case `38ff3169-f8b8-4c4d-b252-26c41f70352b`.

| # | Time (UTC) | Event |
|---|---|---|
| 1 | 2026-12-07T15:51:20Z | HTTP path traversal verified; `OWNED.txt` and `OWNED.txt.meta` written outside the cache |
| 2 | 2026-12-07T15:51:20Z | Second-stage `~/.bashrc` execution verified (`MARKER: RCE_OK`) |
| 3 | 2026-12-07T15:53:04Z | Negative control with literal `../` verified; file stayed in cache |
| 4 | 2026-12-07T15:55:32Z | Full report generated |
| 5 | 2026-12-07T16:33:08Z | Duplicate/novelty sweep completed; no match |
| 6 | 2026-12-07T16:46:16Z | Upstream notice draft prepared; not sent |
| 7 | 2026-12-07T17:11:16Z | GitHub advisory API confirmed `GHSA-phv4-c98f-77h3` = unrelated OCI `CVE-2026-108698`; version matrix re-verified |
| 8 | 2026-12-07T17:22:31Z | v2 source/version matrix and PoC reproducibility review completed |
| 9 | 2026-12-07T17:31:00Z | v2.1: PoCs isolate `HOME`/`XDG_CACHE_HOME`; CVSS attack vector deferred to CNA; S3 prerequisite stated |
| 10 | 2026-12-07T17:44:00Z | v2.2: HTTP PoC verifies the `.meta` sidecar; evidence 01 regenerated; `SECURITY.md` corrected |
| 11 | 2026-12-07T17:45:33Z | v2.3: VulnCheck submission bundle prepared; maintainer notification delegated to VulnCheck |
| 12 | 2026-12-07T17:49:42Z | Package published publicly at https://github.com/Teycir/hyper-mcp-path-traversal-cve (tag `v2.4`) |
| 13 | 2026-12-07T18:00:02Z | Submitted to VulnCheck — case `38ff3169-f8b8-4c4d-b252-26c41f70352b`; submission tagged `v2.5` |
| 14 | TBD | Maintainer notified (by VulnCheck) |
| 15 | TBD | CVE assignment |
| 16 | TBD | Public advisory / disclosure |
