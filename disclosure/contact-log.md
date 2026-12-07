# Contact log

All timestamps UTC.

| Time | Action | Result |
|---|---|---|
| 2026-12-07T16:33:08Z | Checked NVD, OSV, GitHub advisories/issues/PRs, Snyk, global code search | No matching public report |
| 2026-12-07T17:11:16Z | Queried GitHub advisory API for `GHSA-phv4-c98f-77h3` | Exists; maps to unrelated OCI `CVE-2026-108698` |
| 2026-12-07T16:33:08Z | Checked upstream repository for `SECURITY.md` and private-reporting metadata | None found in the checked tree |
| 2026-12-07T16:46:16Z | Prepared upstream notice draft | Not sent; no confirmed channel |

## Notes

- `https://github.com/hyper-mcp-rs/hyper-mcp` exposes no `SECURITY.md` at the
  checked commit.
- GitHub private vulnerability reporting was not available/confirmed for this
  repository.
- Do not claim vendor contact until a sent message and reply exist.
- If a CNA is engaged, send the CVE draft in `CVE-SUBMISSION.md` with the
  evidence package; keep this log updated.
