#!/usr/bin/env bash
# usage: git_push_as.sh <github-user> [git push args...]   (token via env + credential helper; never in argv/URL)
set -euo pipefail
U="$1"; shift
LPTOK="$(gh auth token -u "$U")" exec git -c credential.helper= \
  -c 'credential.helper=!f() { echo username=x-access-token; echo "password=$LPTOK"; }; f' push "$@"
