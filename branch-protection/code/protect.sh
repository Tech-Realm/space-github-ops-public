#!/usr/bin/env bash
# usage: protect.sh <owner> <repo> [branch]   (GH_TOKEN of an admin in env)
set -euo pipefail
B="${3:-main}"
gh api -X PUT "repos/$1/$2/branches/$B/protection" --input - <<'EOF'
{"required_status_checks": null, "enforce_admins": true,
 "required_pull_request_reviews": {"required_approving_review_count": 1, "dismiss_stale_reviews": true},
 "restrictions": null, "allow_force_pushes": false, "allow_deletions": false, "required_linear_history": true}
EOF
