# Evidence: commit-hygiene

Recorded by `lp pack check` in the TechRealm sandbox (lp 1.0.7). Re-run it yourself: `logicpacks pack check commit-hygiene`.

## Checks

```yaml
checks:
  - name: hook-rejects-attribution
    run: "f=$(mktemp); printf 'Fix bug\\n\\nCo-authored-by: Bot <bot@example.com>\\n' > $f; bash code/commit-msg $f 2>/dev/null; r1=$?; printf 'Fix bug\\n' > $f; bash code/commit-msg $f; r2=$?; echo \"$r1 $r2\""
    expect_stdout: "1 0"
  - name: scripts-parse
    run: "bash -n code/safe_push.sh && echo ok"
    expect_stdout: "ok"
rubric:
  - "`git log --format='%an %cn %(trailers)'` shows the owner only and no trailers."
```

## Version 1.0.0: 9 of 9 recorded runs passed

| when | route | inputs | env | result | secs |
|---|---|---|---|---|---|
| 2026-12-04T00:19:00 | gh-cli | default | darwin-a8f040c2 | PASS | 0.05 |
| 2026-12-04T00:19:37 | gh-cli | default | darwin-a8f040c2 | PASS | 0.05 |
| 2026-12-04T10:13:07 | gh-cli | default | darwin-a8f040c2 | PASS | 0.24 |
| 2026-12-04T17:58:56 | gh-cli | default | darwin-a8f040c2 | PASS | 2.14 |
| 2026-12-04T17:58:56 | gh-cli | default | darwin-a8f040c2 | PASS | 0.58 |
| 2026-12-04T17:58:56 | gh-cli | default | darwin-a8f040c2 | PASS | 0.11 |
| 2026-12-04T18:10:53 | gh-cli | default | darwin-a8f040c2 | PASS | 1.29 |
| 2026-12-04T18:10:53 | gh-cli | default | darwin-a8f040c2 | PASS | 0.48 |
| 2026-12-04T18:10:55 | gh-cli | default | darwin-a8f040c2 | PASS | 1.62 |

