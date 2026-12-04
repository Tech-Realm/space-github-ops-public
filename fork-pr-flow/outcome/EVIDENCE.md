# Evidence: fork-pr-flow

Recorded by `lp pack check` in the TechRealm sandbox (lp 1.0.7). Re-run it yourself: `logicpacks pack check fork-pr-flow`.

## Checks

```yaml
checks:
  - name: scripts-parse
    run: "bash -n code/invite_read.sh && echo ok"
    expect_stdout: "ok"
rubric:
  - "Contributor has READ only; PRs come from the fork; staging shows the PR; no production secret reachable from staging."
```

## Version 1.0.0: 9 of 9 recorded runs passed

| when | route | inputs | env | result | secs |
|---|---|---|---|---|---|
| 2026-12-04T00:19:01 | gh-cli | default | darwin-a8f040c2 | PASS | 0.01 |
| 2026-12-04T00:19:37 | gh-cli | default | darwin-a8f040c2 | PASS | 0.01 |
| 2026-12-04T10:13:07 | gh-cli | default | darwin-a8f040c2 | PASS | 0.04 |
| 2026-12-04T17:58:57 | gh-cli | default | darwin-a8f040c2 | PASS | 0.11 |
| 2026-12-04T17:58:57 | gh-cli | default | darwin-a8f040c2 | PASS | 0.11 |
| 2026-12-04T17:58:57 | gh-cli | default | darwin-a8f040c2 | PASS | 0.03 |
| 2026-12-04T18:10:52 | gh-cli | default | darwin-a8f040c2 | PASS | 0.38 |
| 2026-12-04T18:10:52 | gh-cli | default | darwin-a8f040c2 | PASS | 0.15 |
| 2026-12-04T18:10:52 | gh-cli | default | darwin-a8f040c2 | PASS | 0.19 |

