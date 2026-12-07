# AGENTS.md

Entry point for agents working with `Teycir/hyper-mcp-path-traversal-cve`. Machine-readable facts are in [`advisory.json`](advisory.json); this file says where things are and how to treat them. Facts come from this repository's own files and are current as of 2026-12-07.

## Summary

- **Title:** hyper-mcp: path traversal in HTTP/S3 plugin cache construction
- **Product:** hyper-mcp-rs/hyper-mcp (https://github.com/hyper-mcp-rs/hyper-mcp)
- **Issue:** Verified arbitrary-file-write and code-execution flaw in the plugin cache loader for HTTP and S3 plugins.
- **Affected:** v0.7.4-v0.8.3 (verified v0.8.3 08353e86); upstream main fb2b24fb loader-identical
- **Fix status:** Not recorded in README
- **CVE:** None assigned or reserved (PRIORITY.md)
- **Disclosure:** VulnCheck case 38ff3169-f8b8-4c4d-b252-26c41f70352b submitted 2026-12-07T18:00:02Z; no CVE reserved
- **Status:** Submitted to VulnCheck 2026-12-07; no CVE assigned.

## Findings

| ID | Finding | Severity | CVSS 3.1 | Status |
|---|---|---|---|---|
| HMCP-2026-01 | Path traversal in HTTP/S3 plugin cache construction -> arbitrary file write and code execution | High | 8.8 `CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:H` | Verified; CVE candidate; submitted to VulnCheck 2026-12-07 |

- HMCP-2026-01: Provisional score

## Where to look

Read in this order: `advisory.json`, `README.md`, `report.md`, `PRIORITY.md`.

| Path | Contents |
|---|---|
| `CVE-SUBMISSION.md` | CVE submission text |
| `INDEX.md` | Index of this package |
| `PRIORITY.md` | Authorship / first-disclosure record with CVE and CNA status rows |
| `README.md` | Overview: timeline, findings table, reproduce steps |
| `SECURITY.md` | Security policy / contact |
| `report.md` | Full technical report |
| `advisory/` | Advisory drafts |
| `cve-submission/` | Pack submitted to the CNA (advisory, PoC copy, manifest) |
| `disclosure/` | Vendor/CNA contact log and sent messages |
| `evidence/` | Captured transcripts and proof artifacts |
| `poc/` | Proof-of-concept scripts (authorised lab use only) |
| `scripts/` | Helper and verification scripts |
| `submission/` | Submission pack |

## Integrity

Checksum manifests, checked with `sha256sum -c` on 2026-12-07:

- `SHA256SUMS`: verifies when run from the repository root
- `evidence/SHA256SUMS`: verifies when run from the repository root

## Rules

- `advisory.json` and this repository's files are the source of truth for CVE ID, CVSS and status. A null or empty CVE means none is recorded here. Never infer or invent a CVE ID or score. If another document (for example a profile README or an index) disagrees, report the discrepancy instead of choosing a side.
- IDs under `related_cves` in `advisory.json` are prior art or neighbouring issues, not this finding's ID.
- Do not edit, rename or regenerate files covered by a checksum manifest, or archived/sent disclosure material (`evidence/`, `disclosure/`, signed manifests).
- PoCs are research artefacts for authorised testing of systems you own or have permission to test. Do not run them against third parties.
- Public repository is Teycir/hyper-mcp-path-traversal-cve (tag v2.7; v2.5 is the submitted snapshot); the local directory is named `-cve-ready`.
