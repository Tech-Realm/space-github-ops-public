# commit-hygiene

Commit rules for every repo: author and committer = the owner only, no Co-Authored-By/AI attribution lines, plain messages, rebase onto origin before pushing; enforced by a commit-msg hook and a safe-push script.

## Goal


## Steps

2. Install the hook: `cp code/commit-msg .git/hooks/commit-msg && chmod +x .git/hooks/commit-msg` (rejects Co-authored-by trailers, 'Generated with' lines and AI-vendor noreply addresses).
3. Before every push: `bash code/safe_push.sh [branch]` = fetch, rebase onto origin/<branch>, push (stops on conflicts).
4. PR/MR descriptions, tags, releases and changelogs follow the same rule.

## Edge cases

- Other sessions push to the same main: always rebase right before pushing.
- GitHub may keep attribution in a merged PR's commits; prevent it, it can't always be removed later.

## Don'ts

- Don't add Co-Authored-By or 'Generated with' lines anywhere.
