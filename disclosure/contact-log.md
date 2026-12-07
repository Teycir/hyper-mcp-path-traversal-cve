# Contact log

All timestamps UTC.

| Time | Action | Result |
|---|---|---|
| 2026-12-07T16:33:08Z | Checked NVD, OSV, GitHub advisories/issues/PRs, Snyk, global code search | No matching public report |
| 2026-12-07T16:33:08Z | Checked upstream repository for `SECURITY.md` and private-reporting metadata | None found in the checked tree |
| 2026-12-07T16:46:16Z | Prepared upstream notice draft | Not sent; no confirmed channel |
| 2026-12-07T17:11:16Z | Queried GitHub advisory API for `GHSA-phv4-c98f-77h3` | Exists; maps to unrelated OCI `CVE-2026-108698` |
| 2026-12-07T17:45:33Z | Prepared VulnCheck submission for HMCP-2026-01 | Maintainer notification delegated to VulnCheck; no message sent by reporter |
| 2026-12-07T17:49:42Z | Published the package publicly at `https://github.com/Teycir/hyper-mcp-path-traversal-cve` (tag `v2.4`) for the VulnCheck submission | Public repository; no vendor contact |
| 2026-12-07T18:00:02Z | Submitted HMCP-2026-01 to VulnCheck | Case `38ff3169-f8b8-4c4d-b252-26c41f70352b`; maintainer notification delegated to VulnCheck |

## Notes

- `https://github.com/hyper-mcp-rs/hyper-mcp` exposes no `SECURITY.md` at the
  checked commit.
- GitHub private vulnerability reporting was not available/confirmed for this
  repository.
- Do not claim vendor contact until a sent message and reply exist.
- Maintainer notification is delegated to VulnCheck with the submission in
  `submission/vulncheck/`; record the issue date and any case ID here when they
  are provided.
- If a CNA is engaged directly, send the CVE draft in `CVE-SUBMISSION.md` with
  the evidence package; keep this log updated.
