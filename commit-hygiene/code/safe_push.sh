#!/usr/bin/env bash
# usage: safe_push.sh [branch]   fetch + rebase onto origin/<branch> + push; stops on conflict
set -euo pipefail
B="${1:-$(git rev-parse --abbrev-ref HEAD)}"
git fetch origin "$B"
git rebase "origin/$B" || { echo "rebase conflict: resolve, then rerun" >&2; exit 1; }
git push origin "HEAD:$B"
