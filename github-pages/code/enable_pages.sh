#!/usr/bin/env bash
# usage: enable_pages.sh <owner> <repo> [branch] [path]
set -euo pipefail
gh api -X POST "repos/$1/$2/pages" -f "source[branch]=${3:-main}" -f "source[path]=${4:-/}" --jq .html_url
