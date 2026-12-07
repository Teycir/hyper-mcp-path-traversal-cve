# Security notice

This repository is an independent vulnerability-research and disclosure package
for hyper-mcp. It is not the upstream project's security policy.

It contains working exploit code for one verified vulnerability; see `report.md`
for scope, evidence, and the proposed fix, and `CVE-SUBMISSION.md` for the
coordinated-disclosure record.

Use it only against systems you own or are authorised to test. The PoCs write to
a disposable `/tmp/opencode/hmcp-poc` tree with an isolated `HOME`, and assume a
locally built target binary.

Report problems with this package (broken PoC, inaccurate claim) through the
private channel named in the submission material; do not open a public issue.
