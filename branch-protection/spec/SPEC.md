# branch-protection

Protect main: require PRs + 1 review + status checks, block force-push and deletion via the REST API; what to do when the free plan returns 403 on private repos (CODEOWNERS, rulesets on paid plans).

## Goal

Nobody (agents included) can push straight to main or force-push over history.

## Steps

1. Read current state (read-only): `gh api repos/<o>/<r>/branches/main/protection` (404 = unprotected, 403 = plan doesn't allow).
2. Apply: `bash code/protect.sh <o> <r> main` (PR required, 1 approval, dismiss stale reviews, no force-push/deletion, linear history).
3. Add `.github/CODEOWNERS` so the owner is requested on every PR.
4. On 403 (free plan + private repo): decide upgrade vs trust + CODEOWNERS; record the decision.

## Edge cases

- Admins can bypass unless enforce_admins is true; agents often run as admin.
- Required status checks must match job names exactly.

## Don'ts

