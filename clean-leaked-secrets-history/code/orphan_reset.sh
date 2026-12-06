#!/usr/bin/env bash
# Replace ALL history of the current branch with one commit of the current (clean) tree. For repos never shared.
set -euo pipefail
B="$(git rev-parse --abbrev-ref HEAD)"
git checkout -q --orphan lp-clean
git add -A
git commit -q -m "${1:-Initial commit}"
git branch -D "$B" >/dev/null
git branch -m "$B"
git reflog expire --expire=now --all && git gc -q --prune=now
echo "history reset: $(git rev-list --count HEAD) commit on $B"
