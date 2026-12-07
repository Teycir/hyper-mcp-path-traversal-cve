# HMCP-2026-01 — hyper-mcp HTTP/S3 plugin cache path traversal → arbitrary file write + second-stage execution

**Severity:** High — CVSS 3.1 **8.8 provisional** `CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:H` ([calculator](https://www.first.org/cvss/calculator/3.1#CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:H))
**Alternate score:** 7.8 if the attack vector is assessed as local (`AV:L`) with the same privilege assumptions — `CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:H`. The score is the reporter's provisional assessment, **not established**; see "CVSS qualification" below.
**CWE:** CWE-22 (Improper Limitation of a Pathname to a Restricted Directory / Path Traversal)

## Affected software

- Vendor: hyper-mcp-rs
- Product: hyper-mcp (crate `hyper-mcp`)
- Confirmed affected by source review: `v0.7.4`, `v0.8.0`, `v0.8.1`, `v0.8.2`, `v0.8.3` and upstream `main`
- Verified version: `0.8.3` (tag object `b1285f0a9e15e4c9db090adde75e359ff7f86843`, peeled commit `08353e866c53ff072af932bd977180596a3746f3`)
- Runtime proof: upstream `main` `fb2b24fbbe662d0c01140987d1b6cb5aacf9bb62` (2026-07-07); loader source identical to `v0.8.3` (`v0.8.3..HEAD` diff empty for `src/wasm/http.rs`, `src/wasm/s3.rs`, `src/wasm/cache.rs`, `src/wasm/mod.rs`)
- Pre-`v0.7.4`: not assessed
- Platform: Linux x86_64 verified; the defect is platform-independent Rust `PathBuf` behaviour

## Summary

`hyper-mcp` builds its plugin cache path from URL path segments. Both loaders check each **raw** segment against `.`/`..` and then push the **percent-decoded** segment into a `PathBuf`:

```rust
if !(path_segment.is_empty() || path_segment == "." || path_segment == "..") {
    wasm_path.push(percent_decode_str(path_segment).decode_utf8()?.as_ref() as &str);
}
```

Validation therefore happens before decoding. `%2F` decodes to `/`; a decoded value beginning with `/` is an absolute path, and `PathBuf::push()` **replaces** the accumulated cache path instead of appending to it. `%2e%2e` similarly becomes `..` only after the check.

The HTTP response body (or S3 object body) is written to the attacker-chosen path **before** WASM compilation/validation runs. The tool call then returns a compile error, but the files remain on disk. The loader also appends `.meta` to the same path and writes JSON metadata, so a single request produces **two** attacker-selected files.

## Root cause

- `src/wasm/http.rs:70-76` — `load_wasm` filters raw segments, then pushes decoded segments.
- `src/wasm/s3.rs:39-45` — `load_wasm_from_s3_or_cache`, same construction.
- `src/wasm/cache.rs` — cache root derivation.
- `src/wasm/http.rs:154-161` — parent creation, WASM write, `.meta` write.
- `src/wasm/s3.rs:79-89` — same two writes.
- `src/service.rs` — `load_plugin` tool gate; `src/config.rs` — `dynamic_loading` default `false`.

Control flow: `hyper_mcp-load_plugin` → `load_wasm` → decoded segment pushed into `cache_dir()`-rooted `PathBuf` → `fs::write(body)` → `.meta` JSON write → WASM compile fails → error returned.

## Verified impact

- Arbitrary file write as the hyper-mcp user, outside the WASM sandbox and outside `allowed_paths`.
- Both writes confirmed experimentally: `OWNED.txt` (body bytes) and `OWNED.txt.meta` (JSON metadata) at the attacker-chosen absolute path.
- Second-stage execution demonstrated: overwrite a sandboxed `~/.bashrc` through the traversal, then start an interactive shell — the planted command ran (`MARKER: RCE_OK`).
- Deterministic; no race condition.

## Not demonstrated / scope limits

- **Reachability:** the PoCs drive hyper-mcp over MCP stdio against a loopback HTTP origin. No network-reachable MCP deployment was tested, so `AV:N` is not established.
- **S3:** the same vulnerable construction is source-confirmed through both write calls, but was not runtime-proven (needs a live bucket and credentials). Exploitation additionally requires the attacker to control or predict an **existing** S3 object whose key matches the requested path, because that path is used as the object key for the body fetch.
- **Default configuration:** `dynamic_loading` defaults to `false`; `load_plugin` otherwise returns "Dynamic loading not enabled". Default installations are not reachable through this tool.
- **Preconditions:** the caller must be able to invoke `hyper_mcp-load_plugin` (or induce an agent to do so) and the process must be able to write the target path.
- The OCI loader is not affected by this path-construction pattern; existing hyper-mcp CVEs cover separate OCI signature issues.

## Steps to reproduce

Full runnable PoCs, raw output, source excerpts, version matrix and SHA-256 manifests are in this package (`poc/`, `evidence/`).

1. Build the vulnerable commit (unmodified upstream source; no build patch required):

```bash
git clone https://github.com/hyper-mcp-rs/hyper-mcp.git
cd hyper-mcp
git checkout fb2b24fbbe662d0c01140987d1b6cb5aacf9bb62
cargo build --release        # rustc 1.96.1; binary sha256 46dd040152b91fae49e6dfec3087f26b45ec0159b6aac03bce86dc4e33679443
```

2. Run the HTTP write PoC from this package:

```bash
python3 poc/poc_path_traversal.py
```

The script starts a loopback HTTP server, launches hyper-mcp with `HOME` and `XDG_CACHE_HOME` under `/tmp/opencode/hmcp-poc/home`, and sends:

```json
{"jsonrpc":"2.0","id":2,"method":"tools/call","params":{"name":"hyper_mcp-load_plugin","arguments":{"name":"evil","config":{"url":"http://127.0.0.1:PORT/%2Ftmp%2Fopencode%2Fhmcp-poc%2FOWNED.txt"}}}}
```

3. Observe the tool returns `isError: true` while both files exist:

```text
FILE_EXISTS: True
FILE_SHA256: 45c11c7a3050e18d491ad75131e26dd89875065a8743bbf5355e29f61a882657
META_EXISTS: True
META_CONTENT: {"etag":null,"last_modified":null,"url":"http://127.0.0.1:55343/%2Ftmp%2Fopencode%2Fhmcp-poc%2FOWNED.txt"}
META_SHA256: c40fcc432526288aabacae54642f12f2b4854cc8d7776e3db7406e815d796d33
```

4. Run the second-stage PoC:

```bash
python3 poc/poc_rce_via_bashrc.py
```

Observe `BASHRC_WRITTEN: True`, then `MARKER: RCE_OK` after `bash -i -c true` with the sandboxed `HOME`.

5. Run the negative control:

```bash
python3 poc/negative_control_literal_dotdot.py
```

Observe `ESCAPED_TARGET_EXISTS: False` and the file inside `$HOME/.cache/hyper-mcp/...`: literal `../` is normalized by the URL parser and is **not** the primitive.

## CVSS qualification

The 8.8 score assumes `AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:H` and is **provisional**. `AV:N` is not demonstrated: the runtime proof used MCP stdio with a loopback HTTP origin, and no network-reachable MCP deployment was tested. Two attacker models exist — direct tool invocation, and an agent induced by attacker-influenced content — with different privilege assumptions. The vector further assumes `dynamic_loading=true` and the ability to invoke the load tool (`PR:L`). We ask the CNA to determine the attack vector and final score. The finding does not depend on any particular CVSS value.

## Recommended fix

1. Do not derive filesystem paths from URL paths. Hash the normalized URL (as the code already does for query strings) and use the digest as the cache filename, storing URL metadata separately.
2. If the directory layout must remain: percent-decode each segment **first**, reject empty, `.`, `..`, absolute, or `/`/`\`-containing decoded segments, then canonicalize and assert `starts_with(cache_dir())`.
3. Apply the same change to `src/wasm/s3.rs`.
4. Add regression tests for `%2F`, `%2e%2e`, double-encoded, mixed-case, and encoded-backslash inputs.

Quick mitigation: keep `dynamic_loading` false; restrict plugin URLs to trusted hosts; run hyper-mcp as an unprivileged user with a read-only home.

## Disclosure

The reporter has **not** contacted the maintainers. No `SECURITY.md` and no private vulnerability-reporting channel were confirmed for `hyper-mcp-rs/hyper-mcp` at the checked commit. This package was submitted to VulnCheck on 2026-12-07T18:00:02Z (case `38ff3169-f8b8-4c4d-b252-26c41f70352b`) with the request that **VulnCheck notify the maintainers** and coordinate disclosure.

No CVE ID is assigned or reserved. No fixed embargo date is proposed; timing is deferred to the maintainers/CNA. The reproduction package is public at <https://github.com/Teycir/hyper-mcp-path-traversal-cve> (tag `v2.5`).

## References

- CWE-22: https://cwe.mitre.org/data/definitions/22.html
- OWASP Path Traversal: https://owasp.org/www-community/attacks/Path_Traversal
- Vulnerable HTTP loader: https://github.com/hyper-mcp-rs/hyper-mcp/blob/v0.8.3/src/wasm/http.rs#L70-L76
- Same pattern, S3: https://github.com/hyper-mcp-rs/hyper-mcp/blob/v0.8.3/src/wasm/s3.rs#L39-L45
- Unrelated existing CVEs: CVE-2026-108698 (CWE-367), CVE-2026-108699 (CWE-347), both OCI/Cosign in `src/wasm/oci.rs`
- Related GHSA: `GHSA-phv4-c98f-77h3` maps to CVE-2026-108698 (unrelated OCI TOCTOU)
