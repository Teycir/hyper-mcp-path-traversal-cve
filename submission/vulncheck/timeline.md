# Disclosure timeline — hyper-mcp HMCP-2026-01 (UTC)

| Time | Event | Proof / artifact |
|---|---|---|
| 2026-12-07T15:51:20Z | HTTP path traversal verified: response body written to `/tmp/opencode/hmcp-poc/OWNED.txt` outside the cache, tool returned `isError: true` | [`../../evidence/01-path-traversal-http.txt`](../../evidence/01-path-traversal-http.txt) · [`../../report.md`](../../report.md) |
| 2026-12-07T15:53:04Z | Negative control with literal `../` verified: file stayed inside `$HOME/.cache/hyper-mcp/...`; percent-decoding isolated as the root cause | [`../../evidence/07-negative-control-literal-dotdot.txt`](../../evidence/07-negative-control-literal-dotdot.txt) |
| 2026-12-07T15:55:32Z | Full PTES report generated | [`../../report.md`](../../report.md) |
| 2026-12-07T16:33:08Z | Duplicate/novelty sweep completed (NVD, OSV, GitHub advisories/issues/PRs, Snyk, global code search): no match for this cache-loader issue | [`../../evidence/09-cve-novelty-20261207.txt`](../../evidence/09-cve-novelty-20261207.txt) · [`../../evidence/06-duplicate-check.txt`](../../evidence/06-duplicate-check.txt) |
| 2026-12-07T16:46:16Z | Upstream notice draft prepared; not sent — no confirmed channel | [`../../advisory/upstream-notice.md`](../../advisory/upstream-notice.md) · [`../../disclosure/contact-log.md`](../../disclosure/contact-log.md) |
| 2026-12-07T17:11:16Z | GitHub advisory API confirmed `GHSA-phv4-c98f-77h3` = unrelated OCI `CVE-2026-108698`; version matrix re-verified across v0.7.4–v0.8.3 and HEAD | [`../../evidence/10-version-matrix.txt`](../../evidence/10-version-matrix.txt) · [`../../evidence/08-duplicate-clarification.txt`](../../evidence/08-duplicate-clarification.txt) |
| 2026-12-07T17:31:00Z | v2.1: all PoCs isolate `HOME`/`XDG_CACHE_HOME`; CVSS attack vector deferred to CNA; S3 prerequisite stated | git history · [`../../report.md`](../../report.md) |
| 2026-12-07T17:44:00Z | v2.2: HTTP PoC verifies the `.meta` sidecar; evidence 01 regenerated; `SECURITY.md` no longer implies a private channel exists | [`../../evidence/01-path-traversal-http.txt`](../../evidence/01-path-traversal-http.txt) · [`../../SECURITY.md`](../../SECURITY.md) |
| 2026-12-07T17:45:33Z | VulnCheck submission bundle prepared: paste-ready details, this timeline, plain-language attack path, attacker-cost analysis, range verification, manifest, priority record | [`details-HMCP-2026-01.md`](details-HMCP-2026-01.md) · [`SHA256SUMS`](SHA256SUMS) |
| 2026-12-07T17:45:33Z | **Decision:** submit HMCP-2026-01 to VulnCheck and delegate maintainer notification to VulnCheck. No vendor message has been sent by the reporter. | [`../../disclosure/contact-log.md`](../../disclosure/contact-log.md) |
| 2026-12-07T17:49:42Z | Package published publicly as the reproduction package for this submission (tag `v2.4`) | <https://github.com/Teycir/hyper-mcp-path-traversal-cve> |
| TBD | VulnCheck case opened | — |
| TBD | Maintainer notified (by VulnCheck) | — |
| TBD | CVE assignment | — |
| TBD | Public disclosure | — |

## Vendor channels

None used by the reporter. `https://github.com/hyper-mcp-rs/hyper-mcp` exposes no `SECURITY.md` at the checked commit, and GitHub private vulnerability reporting was not confirmed for the repository. Maintainer contact is delegated to VulnCheck as part of this submission.

## Claims not made

- No CVE ID, GHSA or CNA case exists for this finding at submission time.
- No vendor acknowledgement of the finding exists.
- No fixed embargo date is proposed; timing is deferred to the maintainers/CNA.
