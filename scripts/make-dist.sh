#!/usr/bin/env bash
# Build the review archive from a clean commit, with no VCS metadata.
#
#   bash scripts/make-dist.sh
#   OUT=/tmp/review.zip bash scripts/make-dist.sh
set -euo pipefail
cd "$(dirname "$0")/.."

if [ -n "$(git status --porcelain)" ]; then
  echo "worktree is not clean; commit first so the archive matches a known revision" >&2
  exit 1
fi

SHA=$(git rev-parse --short HEAD)
OUT=${OUT:-../hyper-mcp-path-traversal-cve-ready-$SHA.zip}
PREFIX=hyper-mcp-path-traversal-cve-ready

rm -f "$OUT"
git archive --format=zip --prefix="$PREFIX/" HEAD -o "$OUT"

TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT
unzip -q "$OUT" -d "$TMP"

if find "$TMP" -name .git -print -quit | grep -q .; then
  echo "FAIL: VCS metadata found in the archive" >&2
  exit 1
fi
if find "$TMP" \( -name '*.pyc' -o -name '__pycache__' -o -name '*.zip' \) -print -quit | grep -q .; then
  echo "FAIL: build artifacts found in the archive" >&2
  exit 1
fi

(
  cd "$TMP/$PREFIX"
  sha256sum -c SHA256SUMS --quiet
  sha256sum -c evidence/SHA256SUMS --quiet
)

echo "OK   $OUT"
echo "sha256 $(sha256sum "$OUT" | cut -d' ' -f1)"
echo "files  $(find "$TMP/$PREFIX" -type f | wc -l)"
echo "commit $SHA"
