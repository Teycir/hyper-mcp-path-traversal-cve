# Upstream notice — hyper-mcp cache path traversal

**Status:** draft, not sent. No security contact was confirmed.

To: hyper-mcp maintainers
Subject: Path traversal in HTTP/S3 plugin cache construction (arbitrary file write, CVE candidate)

## Summary

`hyper-mcp` 0.7.4–0.8.3 constructs the plugin cache path from URL path segments.
`src/wasm/http.rs:70-76` and `src/wasm/s3.rs:39-45` validate the raw segment
against `.`/`..`, then call `PathBuf::push()` with the percent-decoded value. A
segment such as `%2Ftmp%2Fpwn` decodes to an absolute path and replaces the
cache directory. The response body is written to that path before WASM
validation fails. The tool returns an error but the file remains.

This was reproduced at upstream `main` `fb2b24f` (loader source identical to
v0.8.3, tag object `b1285f0...`, peeled commit `08353e8...`). A `.bashrc` write followed by an
interactive shell executed the planted command outside the WASM sandbox.

## Preconditions

- `dynamic_loading: true` (default false).
- The caller can invoke the `hyper_mcp-load_plugin` tool or otherwise supply a
  plugin URL.
- The process can write the target path.

## Minimal reproducer

```
http://127.0.0.1:PORT/%2Ftmp%2Fopencode%2Fhmcp-poc%2FOWNED.txt
```

Expected secure behavior: reject the segment or write only under the cache
directory.

## Suggested fix

Hash the normalized URL to one cache filename. If the directory layout must
remain, percent-decode first and reject empty, `.`, `..`, absolute, or `/`/`\`
containing segments; canonicalize and assert `starts_with(cache_dir())`. Apply
the same change to `src/wasm/s3.rs`.

Full report, evidence, and PoCs are in this repository.

## Disclosure

No CVE ID assigned. No public disclosure date set. Please reply with a
security contact or advisory channel.
