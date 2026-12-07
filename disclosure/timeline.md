# Disclosure timeline

| Time (UTC) | Event |
|---|---|
| 2026-12-07T15:51:20Z | HTTP path traversal verified; `OWNED.txt` written outside cache |
| 2026-12-07T15:53:04Z | Negative control with literal `../` verified; file stayed in cache |
| 2026-12-07T15:55:32Z | Full report generated |
| 2026-12-07T16:33:08Z | Duplicate/novelty sweep completed; no match |
| 2026-12-07T16:46:16Z | Upstream notice draft prepared |
| 2026-12-07T17:11:16Z | GitHub advisory API confirmed `GHSA-phv4-c98f-77h3` = unrelated OCI `CVE-2026-108698` |
| 2026-12-07T17:11:16Z | v2 source/version matrix and PoC reproducibility review completed |
| 2026-12-07T17:31:00Z | v2.1: PoCs isolate `HOME`/`XDG_CACHE_HOME`; CVSS attack vector deferred to CNA; S3 prerequisite stated |
| 2026-12-07T17:44:00Z | v2.2: HTTP PoC verifies the `.meta` sidecar; evidence 01 regenerated; `SECURITY.md` corrected |
| 2026-12-07T17:45:33Z | v2.3: VulnCheck submission bundle prepared; maintainer notification delegated to VulnCheck |
| 2026-12-07T17:49:42Z | Package published publicly at https://github.com/Teycir/hyper-mcp-path-traversal-cve (tag `v2.4`) for the VulnCheck submission |
| TBD | VulnCheck case opened |
| TBD | Maintainer notified (by VulnCheck) |
| TBD | CVE assignment |
| TBD | CVE assignment |
| TBD | Public disclosure |
