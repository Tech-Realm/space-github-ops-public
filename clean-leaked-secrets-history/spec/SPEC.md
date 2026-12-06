# clean-leaked-secrets-history


## Goal

The secret value exists nowhere in the repo's reachable history, and the owner knows exactly what leaked and where.

## Steps

1. Stop: don't push; list findings masked (`gitleaks detect --source . --log-opts=--all --redact`).
2. Tell the owner which key (name + masked hint + where); he decides rotation. Never rotate or revoke keys yourself.
3. Remove from the tree: replace the value with an env NAME / vault reference and commit.
4. Repo never shared: replace history with one orphan commit of the clean tree: `bash code/orphan_reset.sh`.
5. Repo already shared: `git filter-repo --replace-text replacements.txt` (lines `literal:VALUE==>[REDACTED]`, file kept outside the repo and deleted after), then gitleaks again.

## Edge cases

- Orphaned objects keep counting on GitHub (e.g. contribution graph) until server GC; there is no API to force GC.
- Forks and clones keep the old history: rotation is the only real fix once shared.

## Don'ts

- Don't paste the secret into the replacements file inside the repo or into chat.
- Don't rotate, revoke or change real keys yourself.
