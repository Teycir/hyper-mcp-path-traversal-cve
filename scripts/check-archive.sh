#!/usr/bin/env bash
# Verify a review archive before sending it anywhere.
#
#   bash scripts/check-archive.sh ../hyper-mcp-path-traversal-cve-ready-<sha>.zip
set -euo pipefail

ZIP=${1:?usage: check-archive.sh <archive.zip>}
[ -f "$ZIP" ] || { echo "FAIL: no such file: $ZIP" >&2; exit 2; }

TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT

LIST=$(unzip -Z1 "$ZIP")
GIT=$(printf '%s\n' "$LIST" | grep -Ec '(^|/)\.git(/|$)' || true)
PYC=$(printf '%s\n' "$LIST" | grep -Ec '(^|/)__pycache__/|\.pyc$' || true)
ZIPS=$(printf '%s\n' "$LIST" | grep -Ec '\.zip$' || true)

echo "archive : $ZIP"
echo "sha256  : $(sha256sum "$ZIP" | cut -d' ' -f1)"
echo "entries : $(printf '%s\n' "$LIST" | wc -l)"
echo ".git    : $GIT"
echo "pyc     : $PYC"
echo "nested  : $ZIPS"

FAILED=0
[ "$GIT" -eq 0 ] || { echo "FAIL: VCS metadata present"; FAILED=1; }
[ "$PYC" -eq 0 ] || { echo "FAIL: Python cache artifacts present"; FAILED=1; }
[ "$ZIPS" -eq 0 ] || { echo "FAIL: nested archive present"; FAILED=1; }

unzip -q "$ZIP" -d "$TMP"
ROOT=$(find "$TMP" -mindepth 1 -maxdepth 1 -type d | head -1)
[ -n "$ROOT" ] || { echo "FAIL: archive has no top-level directory"; exit 1; }

if [ -f "$ROOT/SHA256SUMS" ]; then
  ( cd "$ROOT" && sha256sum -c SHA256SUMS --quiet ) || { echo "FAIL: top-level manifest"; FAILED=1; }
else
  echo "FAIL: no SHA256SUMS in archive"; FAILED=1
fi
if [ -f "$ROOT/evidence/SHA256SUMS" ]; then
  ( cd "$ROOT" && sha256sum -c evidence/SHA256SUMS --quiet ) || { echo "FAIL: evidence manifest"; FAILED=1; }
else
  echo "FAIL: no evidence/SHA256SUMS in archive"; FAILED=1
fi
if [ -f "$ROOT/submission/vulncheck/SHA256SUMS" ]; then
  ( cd "$ROOT/submission/vulncheck" && sha256sum -c SHA256SUMS --quiet ) || { echo "FAIL: vulncheck manifest"; FAILED=1; }
else
  echo "FAIL: no submission/vulncheck/SHA256SUMS in archive"; FAILED=1
fi

if grep -RIE 'AKIA[0-9A-Z]{16}|ASIA[0-9A-Z]{16}|ghp_[A-Za-z0-9]{36}|github_pat_[A-Za-z0-9_]{20,}|-----BEGIN (RSA |OPENSSH |EC |DSA )?PRIVATE KEY-----' "$ROOT" >/dev/null; then
  echo "FAIL: credential-like material present"; FAILED=1
fi

[ "$FAILED" -eq 0 ] && echo "PASS: archive is submission-safe" || exit 1
