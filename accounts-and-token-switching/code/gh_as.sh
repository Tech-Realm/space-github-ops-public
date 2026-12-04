#!/usr/bin/env bash
# usage: gh_as.sh <github-user> <command...>   e.g. gh_as.sh alice gh api user --jq .login
set -euo pipefail
U="$1"; shift
GH_TOKEN="$(gh auth token -u "$U")" GITHUB_TOKEN="" exec "$@"
