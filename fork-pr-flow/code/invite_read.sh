#!/usr/bin/env bash
# usage: invite_read.sh <org> <repo> <github-user>   (needs GH_TOKEN of an org admin in env)
set -euo pipefail
gh api -X PUT "repos/$1/$2/collaborators/$3" -f permission=pull --jq '.id // "invited"'
