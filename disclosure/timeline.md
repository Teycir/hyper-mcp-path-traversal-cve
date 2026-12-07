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
| TBD | Vendor/CNA contact |
| TBD | CVE assignment |
| TBD | Public disclosure |
