# Package index — hyper-mcp HMCP-2026-01

CWE-22 path traversal in hyper-mcp HTTP/S3 plugin cache construction: arbitrary
file write plus a `.meta` sidecar, with a demonstrated second-stage execution.

| Field | Value |
|---|---|
| Finding | HMCP-2026-01 |
| Vendor / product | hyper-mcp-rs / hyper-mcp 0.7.4–0.8.3 |
| VulnCheck case | `38ff3169-f8b8-4c4d-b252-26c41f70352b` (submitted 2026-12-07T18:00:02Z) |
| Submitted snapshot | tag `v2.5` |
| Files | 37 (36 content + this index) |
| PoCs | 3 |
| Evidence items | 10 |

## Reading order

| If you want to… | Read |
|---|---|
| Triage the finding | [`submission/vulncheck/details-HMCP-2026-01.md`](submission/vulncheck/details-HMCP-2026-01.md) |
| See what happened and when | [`submission/vulncheck/timeline.md`](submission/vulncheck/timeline.md) |
| Understand the bug in plain language | [`cve-submission/attack-path-simple.md`](cve-submission/attack-path-simple.md) |
| Read the full technical report | [`report.md`](report.md) |
| Reproduce it | [`poc/README.md`](poc/README.md) |
| Check the raw proof | [`evidence/`](evidence/) |
| Judge attacker effort and exposure | [`cve-submission/attacker-cost.md`](cve-submission/attacker-cost.md) |
| Verify which versions are affected | [`cve-submission/range-verification.txt`](cve-submission/range-verification.txt) |
| Verify package integrity | [`SHA256SUMS`](SHA256SUMS) · [`scripts/check-archive.sh`](scripts/check-archive.sh) |

## Submission (VulnCheck)

| File | Purpose |
|---|---|
| [`submission/vulncheck/details-HMCP-2026-01.md`](submission/vulncheck/details-HMCP-2026-01.md) | Paste-ready vulnerability record: severity, CWE, affected range, root cause, reproduction, fix, disclosure status |
| [`submission/vulncheck/timeline.md`](submission/vulncheck/timeline.md) | Case record, numbered milestone index, and full UTC timeline with artifact links |
| [`submission/vulncheck/SHA256SUMS`](submission/vulncheck/SHA256SUMS) | Integrity manifest for the two documents above |

## Assessment documents

| File | Purpose |
|---|---|
| [`README.md`](README.md) | Package overview, attack path, reproduction commands, disclosure status |
| [`report.md`](report.md) | Authoritative PTES report (FINAL v2.5): finding detail, requests/responses, impact, fix, evidence inventory, refuted items |
| [`CVE-SUBMISSION.md`](CVE-SUBMISSION.md) | CVE record draft: affected versions, CVSS qualification, submission route, references |
| [`PRIORITY.md`](PRIORITY.md) | Priority and provenance record, with explicit "not claimed" items |
| [`SECURITY.md`](SECURITY.md) | Safety notice for the package (not upstream policy) |
| [`cve-submission/MANIFEST.txt`](cve-submission/MANIFEST.txt) | Submission file list and verification statement |
| [`cve-submission/attack-path-simple.md`](cve-submission/attack-path-simple.md) | One-page narrative, no jargon |
| [`cve-submission/attacker-cost.md`](cve-submission/attacker-cost.md) | Effort and exposure ladder by attacker position |
| [`cve-submission/range-verification.txt`](cve-submission/range-verification.txt) | Version scope, tag/commit matrix, build steps, tested binary hash |

## Reproducers

| File | Purpose |
|---|---|
| [`poc/README.md`](poc/README.md) | Prerequisites, run order, expected output |
| [`poc/poc_path_traversal.py`](poc/poc_path_traversal.py) | HTTP arbitrary write; asserts both the body file and the `.meta` sidecar |
| [`poc/poc_rce_via_bashrc.py`](poc/poc_rce_via_bashrc.py) | Plants a sandboxed `~/.bashrc`, then executes it (`RCE_OK`) |
| [`poc/negative_control_literal_dotdot.py`](poc/negative_control_literal_dotdot.py) | Shows literal `../` is normalized and is **not** the primitive |
| [`poc/config.json`](poc/config.json) | Minimal `dynamic_loading: true` configuration |

All PoCs isolate `HOME` and `XDG_CACHE_HOME` under `/tmp/opencode/hmcp-poc/home`.

## Evidence

| File | Purpose |
|---|---|
| [`evidence/01-path-traversal-http.txt`](evidence/01-path-traversal-http.txt) | Write output: file body, SHA256, `.meta` exists/content/hash |
| [`evidence/02-rce-bashrc.txt`](evidence/02-rce-bashrc.txt) | Second-stage execution: `.bashrc` hash, `BASH_RC`, `RCE_OK` |
| [`evidence/03-build-metadata.txt`](evidence/03-build-metadata.txt) | Commit, crate version, rustc/cargo/python versions |
| [`evidence/04-http-vuln-source.txt`](evidence/04-http-vuln-source.txt) | Vulnerable HTTP loader excerpt with line numbers |
| [`evidence/05-s3-vuln-source.txt`](evidence/05-s3-vuln-source.txt) | Vulnerable S3 loader excerpt with line numbers |
| [`evidence/06-duplicate-check.txt`](evidence/06-duplicate-check.txt) | Initial novelty sweep |
| [`evidence/07-negative-control-literal-dotdot.txt`](evidence/07-negative-control-literal-dotdot.txt) | Control output: path lands inside the cache |
| [`evidence/08-duplicate-clarification.txt`](evidence/08-duplicate-clarification.txt) | Advisory/issue search detail |
| [`evidence/09-cve-novelty-20261207.txt`](evidence/09-cve-novelty-20261207.txt) | NVD/OSV/GHSA novelty result and GHSA clarification |
| [`evidence/10-version-matrix.txt`](evidence/10-version-matrix.txt) | Tag object / commit / line matrix, v0.7.4–HEAD |
| [`evidence/SHA256SUMS`](evidence/SHA256SUMS) | Integrity manifest for the evidence set |

## Disclosure record

| File | Purpose |
|---|---|
| [`disclosure/contact-log.md`](disclosure/contact-log.md) | Authoritative contact log; no vendor contact by the reporter |
| [`disclosure/timeline.md`](disclosure/timeline.md) | Numbered disclosure timeline through VulnCheck submission |
| [`advisory/upstream-notice.md`](advisory/upstream-notice.md) | Maintainer notice draft (not sent; notification delegated to VulnCheck) |

## Integrity and packaging

| File | Purpose |
|---|---|
| [`SHA256SUMS`](SHA256SUMS) | SHA256 for every tracked content file |
| [`scripts/check-archive.sh`](scripts/check-archive.sh) | Verifies a distribution archive: no VCS metadata, no Python cache, no nested zips, all three manifests, credential-pattern scan |
| [`scripts/make-dist.sh`](scripts/make-dist.sh) | Builds a reproducible archive from a clean commit |
| [`LICENSE`](LICENSE) | MIT |

Verify a checkout in three commands:

```bash
sha256sum -c SHA256SUMS --quiet
sha256sum -c evidence/SHA256SUMS --quiet
( cd submission/vulncheck && sha256sum -c SHA256SUMS --quiet )
```

Verify a distribution archive:

```bash
bash scripts/check-archive.sh ../hyper-mcp-path-traversal-cve-ready-v2.6.zip
```
