# PoCs

These scripts target a locally built hyper-mcp binary and a loopback HTTP
server. They write only under `/tmp/opencode/hmcp-poc` (or the path embedded in
the script); they do not touch real user files.

## Prerequisites

```bash
git clone https://github.com/hyper-mcp-rs/hyper-mcp.git
cd hyper-mcp
git checkout fb2b24fbbe662d0c01140987d1b6cb5aacf9bb62
cargo build --release
```

The scripts expect the binary at:

```
~/Repos/hyper-mcp/target/release/hyper-mcp
```

Override with `HMCP_BIN=/path/to/hyper-mcp` if needed. The scripts create
`/tmp/opencode/hmcp-poc/` and a minimal `config.json` with
`dynamic_loading: true` if those are absent; they do not require a pre-seeded
cache directory.

## Run

```bash
python3 poc_path_traversal.py
python3 poc_rce_via_bashrc.py
python3 negative_control_literal_dotdot.py
```

## Expected

- `poc_path_traversal.py`: `FILE_EXISTS: True`, body equals the marker, tool
  result is `isError: true`; `META_EXISTS: True` with the JSON sidecar at
  `OWNED.txt.meta` written to the same attacker-chosen path.
- `poc_rce_via_bashrc.py`: `BASHRC_WRITTEN: True`, `MARKER: RCE_OK`.
- `negative_control_literal_dotdot.py`: `ESCAPED_TARGET_EXISTS: False` and the
  cache path is under `$HOME/.cache/hyper-mcp/...`.

## Safety

Use a disposable checkout and a sandboxed `HOME`. The path traversal primitive
is arbitrary-write; do not point it at production files.
