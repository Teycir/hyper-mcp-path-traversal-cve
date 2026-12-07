# Security notice

This repository is an independent vulnerability-research and disclosure package
for hyper-mcp. It is not the upstream project's security policy. No private
reporting channel for this package has been established yet; the disclosure log
in `disclosure/contact-log.md` records the contact status.

It contains working exploit code for one verified vulnerability. See `report.md`
for scope, evidence, and the proposed fix, and `CVE-SUBMISSION.md` for the
coordinated-disclosure record.

Use it only against systems you own or are authorised to test. The PoCs write to
a disposable `/tmp/opencode/hmcp-poc` tree with an isolated `HOME`, and assume a
locally built target binary.

Do not open a public issue about an exploitable problem in this package while
disclosure is pending.
