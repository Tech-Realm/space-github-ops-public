# fork-pr-flow

Outside developer flow: contributor gets READ on a private org repo, works in a fork, opens PRs; the owner reviews and merges; fork-PR CI and a staging deploy of the latest PR without exposing secrets.

## Goal

A teammate contributes code without write access to main and without any production secrets.

## Steps

1. Invite with READ: `gh api -X PUT repos/<org>/<repo>/collaborators/<user> -f permission=pull`.
2. Contributor forks (`gh repo fork <org>/<repo> --clone`), branches, pushes to the fork and opens a PR to main.
3. Allow CI on fork PRs in private repos (org admin, UI only): Org Settings > Actions > General > Fork pull request workflows in private repositories > run workflows from fork PRs, no secrets, no write tokens, require approval.
4. Staging: a small picker deploys the most recently updated open PR from allowed authors (else main) to a staging host behind an access gate; prod untouched.
5. Owner reviews and merges; contributor rebases their branch on main for the next PR.
6. Give staging only low-risk keys (LLM keys); withhold payment, wallet, phone, tunnel, signing and production DB keys.

## Edge cases

- The API refuses the fork-PR workflow setting: it needs the org UI.
- Branch protection on private repos needs a paid plan; use CODEOWNERS + trust or upgrade.
- Clean secrets from history BEFORE inviting anyone (see clean-leaked-secrets-history).

## Don'ts

- Don't give an outside developer write/admin, shell on production hosts, or production keys.
- Don't let staging message real customers (send allowlists).
