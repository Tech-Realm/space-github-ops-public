# accounts-and-token-switching

Use several GitHub accounts from one machine safely: per-command tokens via `gh auth token -u <user>` passed through env (GH_TOKEN or a git credential helper), never `gh auth switch`, never tokens in argv or remote URLs.

## Goal

Any agent can act as the right account for one command without changing global state other agents depend on.

## Steps

1. See who is logged in: `gh auth status` (several accounts can sit in the keyring).
2. Run one gh command as a user: `bash code/gh_as.sh <user> gh repo list <owner> --limit 5` (sets GH_TOKEN in the child env only).
3. Push as a user: `bash code/git_push_as.sh <user> origin main` (token reaches git through a credential helper reading an env var).
4. Use the account that owns/has admin on the target org (check `gh api orgs/<org>/memberships/<user>`).
5. For tokens stored in the LogicPacks vault: `lp run -- gh ...` with GITHUB_TOKEN as a sealed placeholder.

## Edge cases

- `gh auth switch` changes global state: parallel agents race and push as the wrong user.
- A token in a remote URL (`https://x-access-token:TOKEN@github.com/...`) lands in shell history, process lists and .git/config.
- Different accounts have different scopes (some lack delete_repo); check `gh auth status` scopes before destructive calls.
- GraphQL as the owner shows private counts; use another account's token to see what the public sees.

## Don'ts

- Don't run `gh auth switch` in shared sessions.
- Don't paste tokens into chat or files; if one leaks, the owner decides rotation.
- Don't write tokens into remote URLs or argv.
