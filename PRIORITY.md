# Priority record — hyper-mcp HTTP/S3 plugin cache path traversal

Citation-ready statement of authorship and disclosure status. Cite this file with
the package archive hash; the CVE assigning body can reference it so credit
follows the research if the same issue is reported again.

| Field | Value |
|---|---|
| Finding | HTTP/S3 plugin cache path construction escapes the cache: arbitrary file write plus second-stage execution |
| Finding ID | HMCP-2026-01 |
| Affected | hyper-mcp v0.7.4–v0.8.3 (verified v0.8.3 `08353e86`); upstream `main` `fb2b24fb` loader-identical |
| Reporter | Teycir |
| Research completed | 2026-12-07T15:51:20Z (write), 15:53:04Z (negative control) |
| Report generated | 2026-12-07T15:55:32Z |
| Package | `hyper-mcp-path-traversal-cve-ready` (this repository) |
| Public repository | https://github.com/Teycir/hyper-mcp-path-traversal-cve |
| Package tag | `v2.5` (submission record; `v2.4` is the publication snapshot) |
| Maintainer notified | No — notification delegated to VulnCheck (case `38ff3169-f8b8-4c4d-b252-26c41f70352b`) |
| CVE | None assigned or reserved |
| CNA | VulnCheck case `38ff3169-f8b8-4c4d-b252-26c41f70352b`, submitted 2026-12-07T18:00:02Z; no CVE reserved |
| Public advisory | None |

## Basis for priority

- The report and reproduction package existed before any public advisory or CVE
  for this cache-loader issue; novelty sweep on 2026-12-07T16:33:08Z found no
  match in NVD, OSV, GitHub advisories/issues/PRs, Snyk or global code search.
- The package git history records each revision and its timestamp, and the
  report is versioned (v1 → v2 → v2.1 → v2.2 → v2.3).
- The novelty evidence and version matrix are hash-pinned in `SHA256SUMS`.

## Independent timestamps

- Public repository published 2026-12-07T17:49:42Z:
  <https://github.com/Teycir/hyper-mcp-path-traversal-cve> (tag `v2.4`).
- No Wayback Machine snapshot, Software Heritage visit or other third-party
  archive had been captured at publication time.

## Not claimed

- No CVE ID, GHSA, CNA case ID or maintainer acknowledgement of the finding.
- No vendor contact by the reporter; maintainer notification is VulnCheck's task.
- Severity and CVSS are the reporter's provisional assessment, not confirmed.
- No priority over any private report that may already exist.
