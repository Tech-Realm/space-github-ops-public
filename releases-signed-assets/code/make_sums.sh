#!/usr/bin/env bash
# usage: make_sums.sh DIST_DIR   -> DIST_DIR/SHA256SUMS and DIST_DIR/<file>.sha256 for each file
set -euo pipefail
cd "$1"
rm -f SHA256SUMS
for f in *; do
  case "$f" in *.sha256|SHA256SUMS|*.asc|*.sig) continue;; esac
  [ -f "$f" ] || continue
  shasum -a 256 "$f" | tee -a SHA256SUMS > "$f.sha256"
done
shasum -a 256 -c SHA256SUMS >/dev/null && echo "sums ok ($(wc -l < SHA256SUMS | tr -d ' ') files)"
