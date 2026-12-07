# hyper-mcp — path traversal in HTTP/S3 plugin cache construction (CVE candidate)

CVE-ready disclosure pack for a verified arbitrary-file-write and code-execution
flaw in [`hyper-mcp-rs/hyper-mcp`](https://github.com/hyper-mcp-rs/hyper-mcp).

**Public repository:** <https://github.com/Teycir/hyper-mcp-path-traversal-cve>
(tag `v2.7`; `v2.5` is the submitted snapshot).

## Contents

| Section | Covers |
|---|---|
| [Finding](#finding) | ID, severity, CVSS, affected versions, reachability, impact |
| [Attack path](#attack-path) | One-diagram flow from untrusted content to file write |
| [Reproduce](#reproduce) | Build, run the three PoCs, expected results |
| [Timeline](#timeline) | Verification through VulnCheck submission |
| [Evidence](#evidence) | Report, evidence set, PoCs, submission bundle |
| [Recommended fix](#recommended-fix) | Code fix and quick mitigations |
| [Build the review archive](#build-the-review-archive) | Reproducible archive and integrity check |
| [Disclosure status](#disclosure-status) | Contact state, case ID, publication |
| [Package index](INDEX.md) | Every file, its purpose, and reading order |
| [License](#license) | Terms of use |

The HTTP and S3 plugin loaders build a cache path from URL path segments. They
check the **raw** segment for `.`/`..`, then push the **percent-decoded** value
into a `PathBuf`. `%2F` decodes to `/`; a decoded value beginning with `/` is
absolute, and `PathBuf::push()` replaces the accumulated cache path. The
attacker-controlled response body is written to the resulting path before WASM
validation rejects the plugin. A second-order `.bashrc` chain demonstrates
execution outside the WASM sandbox.

**Status:** verified locally against upstream `main` `fb2b24f` (loader source identical to `v0.8.3`); no public CVE, GHSA, OSV, or Snyk match found for this cache-loader issue. The related hyper-mcp GHSA checked (`GHSA-phv4-c98f-77h3` / `CVE-2026-108698`) is an unrelated OCI signature-verification TOCTOU. No CVE ID assigned yet. Vendor notification is a draft, not sent.

## Finding

| ID | Severity | CVSS 3.1 | CWE | Status |
|---|---|---|---|---|
| HMCP-2026-01 | High | 8.8 provisional `AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:H` | CWE-22 | Verified; CVE candidate |

**Affected:** `hyper-mcp` `0.7.4`–`0.8.3`; pre-`0.7.4` not assessed. Runtime
proof captured at upstream `main` `fb2b24fbbe662d0c01140987d1b6cb5aacf9bb62`
(2026-07-07), where the loader source is identical to `v0.8.3` (tag object
`b1285f0a9e15e4c9db090adde75e359ff7f86843`, peeled commit
`08353e866c53ff072af932bd977180596a3746f3`). The `v0.8.3..HEAD` diff for the
loader files is empty.

**Reachability:** `dynamic_loading` must be `true`; the default is `false`, and
`load_plugin` otherwise returns `"Dynamic loading not enabled"`. The CVSS score
is provisional and conditional on a deployment enabling runtime plugin loading
and accepting a client/agent-controlled URL.

**Impact:** arbitrary file write as the hyper-mcp user, outside the WASM
sandbox and outside `allowed_paths`; demonstrated `.bashrc` execution after the
next interactive shell. No race condition.

## Attack path

```
attacker-influenced tool result / web page / repository text
        |
        v
agent calls hyper_mcp-load_plugin with attacker URL
        |
        v
http://host/%2Ftmp%2F... or s3://bucket/%2Ftmp%2F...
        |
        v
raw segment passes "."/".." check -> percent-decoded absolute path
        |
        v
PathBuf::push replaces cache_dir() -> response body written to chosen path
        |
        v
~/.bashrc / authorized_keys / git hook / service unit -> execution or persistence
```

## Reproduce

Prerequisites: Linux x86_64, Rust 1.96.1, Python 3.12, `git`, `curl`.

```bash
git clone https://github.com/hyper-mcp-rs/hyper-mcp.git
cd hyper-mcp
git checkout fb2b24fbbe662d0c01140987d1b6cb5aacf9bb62
cargo build --release
```

Run from this repo:

```bash
python3 poc/poc_path_traversal.py
python3 poc/poc_rce_via_bashrc.py
python3 poc/negative_control_literal_dotdot.py
```

Expected: the first writes `/tmp/opencode/hmcp-poc/OWNED.txt` while the tool
returns `isError: true`; the second writes a sandboxed `.bashrc` and produces
`RCE_MARKER` containing `RCE_OK`; the third writes only inside the cache
directory, proving literal `../` is not the primitive.

See [`poc/README.md`](poc/README.md) and [`report.md`](report.md#rt-01--path-traversal-in-https3-plugin-cache-path-construction-allows-arbitrary-file-write-with-second-stage-code-execution).

## Timeline

All timestamps UTC. The full, artifact-linked version is
[`submission/vulncheck/timeline.md`](submission/vulncheck/timeline.md).

| Time (UTC) | Event |
|---|---|
| 2026-12-07T15:51:20Z | HTTP write verified: body and `.meta` sidecar land outside the cache; tool returns `isError: true` |
| 2026-12-07T15:51:20Z | Second stage verified: planted `~/.bashrc` executed by `bash -i -c true` (`RCE_OK`) |
| 2026-12-07T15:53:04Z | Negative control: literal `../` stays inside `$HOME/.cache/hyper-mcp/...` |
| 2026-12-07T15:55:32Z | Full report generated |
| 2026-12-07T16:33:08Z | Duplicate/novelty sweep: no public match |
| 2026-12-07T17:11:16Z | `GHSA-phv4-c98f-77h3` confirmed unrelated (CVE-2026-108698); version matrix re-verified |
| 2026-12-07T17:31:00Z | v2.1: `HOME`/`XDG_CACHE_HOME` isolation; CVSS attack vector deferred to CNA |
| 2026-12-07T17:44:00Z | v2.2: `.meta` assertion added; evidence 01 regenerated |
| 2026-12-07T17:45:33Z | v2.3: VulnCheck submission bundle; maintainer notification delegated |
| 2026-12-07T17:49:42Z | v2.4: package published publicly with a tagged snapshot |
| 2026-12-07T18:00:02Z | **Submitted to VulnCheck** — case `38ff3169-f8b8-4c4d-b252-26c41f70352b`; tag `v2.5` |
| TBD | Maintainer notified by VulnCheck |
| TBD | CVE assignment |
| TBD | Public advisory / disclosure |

## Evidence

- [`INDEX.md`](INDEX.md) — package index: every file, its purpose, and a reading order.
- [`report.md`](report.md) — full PTES report, FINAL, timestamped.
- [`CVE-SUBMISSION.md`](CVE-SUBMISSION.md) — triage-ready CVE record.
- [`evidence/`](evidence/) — raw PoC output, vulnerable source, build metadata,
  duplicate/novelty checks, negative control.
- [`poc/`](poc/) — runnable PoCs and config.
- [`cve-submission/`](cve-submission/) — plain-language attack path, attacker-cost
  analysis, range verification, submission manifest.
- [`submission/vulncheck/`](submission/vulncheck/) — paste-ready VulnCheck details
  and UTC timeline.
- [`PRIORITY.md`](PRIORITY.md) — priority and provenance record.
- [`advisory/upstream-notice.md`](advisory/upstream-notice.md) — vendor notice draft.
- [`disclosure/`](disclosure/) — contact log and timeline.

## Recommended fix

Do not map URL paths to filesystem paths. Hash the normalized URL to one cache
filename and keep URL metadata separately. If the directory layout must stay,
percent-decode each segment first and reject decoded segments that are empty,
`.`, `..`, absolute, or contain `/` or `\`; then canonicalize and assert
`starts_with(cache_dir())`. Apply the same change to `src/wasm/s3.rs`.

Quick mitigation: keep `dynamic_loading` false, restrict plugin URLs to trusted
hosts, and run hyper-mcp as an unprivileged account with a read-only home.

## Build the review archive

```bash
OUT=../hyper-mcp-path-traversal-cve-ready-v2.7.zip bash scripts/make-dist.sh
bash scripts/check-archive.sh ../hyper-mcp-path-traversal-cve-ready-v2.7.zip
```

The archive is built from a clean commit with `git archive`, so it contains no
`.git/`, no remote URL, no author email, and no Python cache files. The check
script rejects any archive that ships those or fails any of the three checksum
manifests.

## Disclosure status

- Verified: 2026-12-07T15:51:20Z (write) and 2026-12-07T15:53:04Z (control).
- Duplicate/novelty check: 2026-12-07T16:33:08Z, updated 2026-12-07T17:11:16Z; no match for this cache-loader issue; existing GHSA/CVE is unrelated OCI.
- Vendor notice: draft only; not sent. `SECURITY.md` and private-reporting fields are
  absent upstream, so maintainer notification is delegated to VulnCheck.
- VulnCheck: submitted 2026-12-07T18:00:02Z, case
  `38ff3169-f8b8-4c4d-b252-26c41f70352b`; maintainer notification delegated to
  VulnCheck, no reporter-to-maintainer contact.
- Published: 2026-12-07T17:49:42Z at
  <https://github.com/Teycir/hyper-mcp-path-traversal-cve> (tag `v2.4`; current
  submission tag `v2.5`).
- CVE: not assigned. See [`CVE-SUBMISSION.md`](CVE-SUBMISSION.md).

## License

MIT. The vulnerability research and PoCs are provided for authorised testing.
