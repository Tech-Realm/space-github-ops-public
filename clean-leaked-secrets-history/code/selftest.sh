#!/usr/bin/env bash
# Commit a fake secret (built at runtime), remove it with orphan_reset.sh, prove history no longer has it.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
T=$(mktemp -d); cd "$T"; git init -q -b main
git -c user.name=t -c user.email=t@example.com commit -q --allow-empty -m init
FAKE="$(python3 -c "print('gh'+'p_'+'Z'*36)")"
echo "token=$FAKE" > cfg.txt; git add cfg.txt; git -c user.name=t -c user.email=t@example.com commit -q -m leak
echo "token=\${GITHUB_TOKEN}" > cfg.txt
git -c user.name=t -c user.email=t@example.com -c commit.gpgsign=false add -A
GIT_AUTHOR_NAME=t GIT_AUTHOR_EMAIL=t@example.com GIT_COMMITTER_NAME=t GIT_COMMITTER_EMAIL=t@example.com bash "$HERE/orphan_reset.sh" "clean"
if git log --all -p | grep -q "$FAKE"; then echo "still in history"; exit 1; fi
echo "history clean"
