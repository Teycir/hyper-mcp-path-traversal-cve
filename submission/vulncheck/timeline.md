# Disclosure timeline — hyper-mcp HMCP-2026-01 (UTC)

## Case record

| Field | Value |
|---|---|
| Finding | HMCP-2026-01 — CWE-22 path traversal in HTTP/S3 plugin cache construction (arbitrary file write + `.meta` sidecar, second-stage execution) |
| Vendor | hyper-mcp-rs |
| Product | hyper-mcp 0.7.4–0.8.3; upstream `main` `fb2b24f` loader-identical |
| Reporter | Teycir |
| VulnCheck case | `38ff3169-f8b8-4c4d-b252-26c41f70352b` |
| Submitted to VulnCheck | 2026-12-07T18:00:02Z |
| Maintainer notification | Delegated to VulnCheck; no reporter-to-vendor contact |
| CVE | None assigned or reserved |
| Public package | https://github.com/Teycir/hyper-mcp-path-traversal-cve (tag `v2.5`) |

## Index

| # | Milestone |
|---|---|
| 1 | HTTP arbitrary write verified |
| 2 | Second-stage `.bashrc` execution verified |
| 3 | Negative control (`../`) verified |
| 4 | Full report generated |
| 5 | Duplicate / novelty sweep |
| 6 | Maintainer notice drafted (not sent) |
| 7 | GHSA clarification and version matrix |
| 8 | v2 package |
| 9 | v2.1 HOME isolation |
| 10 | v2.2 `.meta` evidence and SECURITY.md correction |
| 11 | v2.3 VulnCheck bundle; notification delegated |
| 12 | v2.4 public repository and tag |
| 13 | Submitted to VulnCheck (case opened) |
| 14 | Maintainer notified by VulnCheck — pending |
| 15 | CVE assignment — pending |
| 16 | Public advisory / disclosure — pending |

## Timeline

| # | Time (UTC) | Event | Artifact |
|---|---|---|---|
| 1 | 2026-12-07T15:51:20Z | HTTP path traversal verified: response body written to `/tmp/opencode/hmcp-poc/OWNED.txt` outside the cache while the tool returned `isError: true`; `.meta` sidecar written to the same attacker-chosen path | [`../../evidence/01-path-traversal-http.txt`](../../evidence/01-path-traversal-http.txt) |
| 2 | 2026-12-07T15:51:20Z | Second-stage execution verified: sandboxed `~/.bashrc` planted through the traversal, then executed by `bash -i -c true` (`MARKER: RCE_OK`) | [`../../evidence/02-rce-bashrc.txt`](../../evidence/02-rce-bashrc.txt) |
| 3 | 2026-12-07T15:53:04Z | Negative control with literal `../` verified: file stayed inside `$HOME/.cache/hyper-mcp/...`; percent-decoding isolated as the root cause | [`../../evidence/07-negative-control-literal-dotdot.txt`](../../evidence/07-negative-control-literal-dotdot.txt) |
| 4 | 2026-12-07T15:55:32Z | Full PTES report generated | [`../../report.md`](../../report.md) |
| 5 | 2026-12-07T16:33:08Z | Duplicate/novelty sweep completed (NVD, OSV, GitHub advisories/issues/PRs, Snyk, global code search): no match for this cache-loader issue | [`../../evidence/09-cve-novelty-20261207.txt`](../../evidence/09-cve-novelty-20261207.txt) · [`../../evidence/06-duplicate-check.txt`](../../evidence/06-duplicate-check.txt) |
| 6 | 2026-12-07T16:46:16Z | Upstream notice draft prepared; not sent — no confirmed channel | [`../../advisory/upstream-notice.md`](../../advisory/upstream-notice.md) · [`../../disclosure/contact-log.md`](../../disclosure/contact-log.md) |
| 7 | 2026-12-07T17:11:16Z | GitHub advisory API confirmed `GHSA-phv4-c98f-77h3` = unrelated OCI `CVE-2026-108698`; version matrix re-verified across v0.7.4–v0.8.3 and HEAD | [`../../evidence/10-version-matrix.txt`](../../evidence/10-version-matrix.txt) · [`../../evidence/08-duplicate-clarification.txt`](../../evidence/08-duplicate-clarification.txt) |
| 8 | 2026-12-07T17:22:31Z | v2: provisional CVSS, version matrix, reproducible PoC paths, S3 evidence, GHSA novelty note | git history |
| 9 | 2026-12-07T17:31:00Z | v2.1: all PoCs isolate `HOME`/`XDG_CACHE_HOME`; CVSS attack vector deferred to CNA; S3 prerequisite stated | git history |
| 10 | 2026-12-07T17:44:00Z | v2.2: HTTP PoC verifies the `.meta` sidecar; evidence 01 regenerated; `SECURITY.md` no longer implies a private channel exists | [`../../evidence/01-path-traversal-http.txt`](../../evidence/01-path-traversal-http.txt) · [`../../SECURITY.md`](../../SECURITY.md) |
| 11 | 2026-12-07T17:45:33Z | v2.3: VulnCheck submission bundle prepared (details, this timeline, attack path, attacker cost, range verification, manifest, priority record); maintainer notification delegated to VulnCheck | [`details-HMCP-2026-01.md`](details-HMCP-2026-01.md) · [`../../disclosure/contact-log.md`](../../disclosure/contact-log.md) |
| 12 | 2026-12-07T17:49:42Z | v2.4: package published publicly as the reproduction package; tag `v2.4` pushed | <https://github.com/Teycir/hyper-mcp-path-traversal-cve> |
| 13 | 2026-12-07T18:00:02Z | **Submitted to VulnCheck** — case `38ff3169-f8b8-4c4d-b252-26c41f70352b`; package tagged `v2.5` for the submission record. Maintainer notification remains delegated to VulnCheck | [`SHA256SUMS`](SHA256SUMS) · [`../../disclosure/contact-log.md`](../../disclosure/contact-log.md) |
| 14 | TBD | Maintainer notified (by VulnCheck) | — |
| 15 | TBD | CVE assignment | — |
| 16 | TBD | Public advisory / disclosure | — |

## Vendor channels

None used by the reporter. `https://github.com/hyper-mcp-rs/hyper-mcp` exposes no `SECURITY.md` at the checked commit, and GitHub private vulnerability reporting was not confirmed for the repository. Maintainer contact is delegated to VulnCheck as part of case `38ff3169-f8b8-4c4d-b252-26c41f70352b`.

## Claims not made

- No CVE ID, GHSA or CNA case exists for this finding beyond the VulnCheck tracking case above.
- No vendor acknowledgement of the finding exists.
- No fixed embargo date is proposed; timing is deferred to the maintainers/VulnCheck/CNA.
