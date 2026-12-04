<!-- lp:generated:start -->
# GitHub ops (public packs): pack index

Space `github-ops-public` · category agents-ai · visibility public-approved · owner waleed

## agents-ai

### accounts-and-token-switching 1.0.0

Use several GitHub accounts from one machine safely: per-command tokens via `gh auth token -u <user>` passed through env (GH_TOKEN or a git credential helper), never `gh auth switch`, never tokens in argv or remote URLs.

Goal: Any agent can act as the right account for one command without changing global state other agents depend on.

- path: `accounts-and-token-switching/`
- keys: GITHUB_TOKEN
- tools: gh, git, bash
- tested with: claude-opus-5-5
- checks: L1 executed · 3/3 via gh-cli · reliability 2/4

### branch-protection 1.0.0

Protect main: require PRs + 1 review + status checks, block force-push and deletion via the REST API; what to do when the free plan returns 403 on private repos (CODEOWNERS, rulesets on paid plans).

Goal: Nobody (agents included) can push straight to main or force-push over history.

- path: `branch-protection/`
- keys: GITHUB_TOKEN
- tools: gh
- tested with: claude-opus-5-5
- checks: L2 test-verified · 2/2 via gh-cli · reliability 3/3

### clean-leaked-secrets-history 1.0.0

A secret got committed: stop pushing, remove it from the tree and from history (orphan commit for not-yet-shared repos, git filter-repo --replace-text otherwise), verify with gitleaks, force-push only with OK; rotation is Waleed's call.

Goal: The secret value exists nowhere in the repo's reachable history, and the owner knows exactly what leaked and where.

- path: `clean-leaked-secrets-history/`
- keys: none
- tools: git, gitleaks, git-filter-repo (pip)
- tested with: claude-opus-5-5
- checks: L2 test-verified · 2/2 via gh-cli · reliability 3/3

### commit-hygiene 1.0.0

Commit rules for every repo: author and committer = Waleed only, no Co-Authored-By/AI attribution lines, plain messages, rebase onto origin before pushing; enforced by a commit-msg hook and a safe-push script.

- path: `commit-hygiene/`
- keys: none
- tools: git, bash
- tested with: claude-opus-5-5
- checks: L2 test-verified · 2/2 via gh-cli · reliability 3/3

### fork-pr-flow 1.0.0

Outside developer flow: contributor gets READ on a private org repo, works in a fork, opens PRs; the owner reviews and merges; fork-PR CI and a staging deploy of the latest PR without exposing secrets.

Goal: A teammate contributes code without write access to main and without any production secrets.

- path: `fork-pr-flow/`
- keys: GITHUB_TOKEN
- tools: gh, git
- tested with: claude-opus-5-5
- checks: L2 test-verified · 1/1 via gh-cli · reliability 3/3

### github-pages 1.0.0

Publish a static site on GitHub Pages (branch or Actions build), check it, and know when to use Cloudflare Pages instead (git-connected previews, custom domains on our Cloudflare zones).

Goal: A static demo or docs site live at <user>.github.io/<repo> (or a custom domain) with one command.

- path: `github-pages/`
- keys: GITHUB_TOKEN
- tools: gh, curl
- tested with: claude-opus-5-5
- checks: L2 test-verified · 2/2 via gh-cli · reliability 3/3

### releases-signed-assets 1.0.0

Ship a versioned release: changelog, tag, build artifacts, SHA-256 sums (and optional GPG/cosign signatures or Apple notarization), `gh release create` with assets, and a verify step users can run.

Goal: Users (and installers) can verify that a downloaded asset is exactly what we built.

- path: `releases-signed-assets/`
- keys: GITHUB_TOKEN
- tools: gh, git, shasum, gpg (optional), cosign (optional)
- tested with: claude-opus-5-5
- checks: L2 test-verified · 1/1 via gh-cli · reliability 3/3
<!-- lp:generated:end -->
