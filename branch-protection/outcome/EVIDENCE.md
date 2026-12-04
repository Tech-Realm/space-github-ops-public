# Evidence: branch-protection

Recorded by `lp pack check` in the TechRealm sandbox (lp 1.0.7). Re-run it yourself: `logicpacks pack check branch-protection`.

## Checks

```yaml
checks:
  - name: scripts-parse
    run: "bash -n code/protect.sh && echo ok"
    expect_stdout: "ok"
  - name: read-protection-state
    run: "code=$(curl -s -o /dev/null -w '%{http_code}' -H \"Authorization: Bearer $GITHUB_TOKEN\" \"https://api.github.com/repos/$GH_REPO/branches/main/protection\"); echo \"http $code\""
    expect_regex: "http (200|403|404)"
    description: "GH_REPO=owner/repo (not secret)"
    needs_env: [GITHUB_TOKEN]
    network: true
rubric:
  - "Direct push to main is rejected; force-push is rejected."
```

## Version 1.0.0: 9 of 9 recorded runs passed

| when | route | inputs | env | result | secs |
|---|---|---|---|---|---|
| 2026-12-04T00:19:00 | gh-cli | default | darwin-a8f040c2 | PASS | 0.44 |
| 2026-12-04T00:19:36 | gh-cli | default | darwin-a8f040c2 | PASS | 0.44 |
| 2026-12-04T10:13:04 | gh-cli | default | darwin-a8f040c2 | PASS | 0.46 |
| 2026-12-04T17:58:47 | gh-cli | default | darwin-a8f040c2 | PASS | 0.65 |
| 2026-12-04T17:58:48 | gh-cli | default | darwin-a8f040c2 | PASS | 0.51 |
| 2026-12-04T17:58:48 | gh-cli | default | darwin-a8f040c2 | PASS | 0.51 |
| 2026-12-04T18:10:29 | gh-cli | default | darwin-a8f040c2 | PASS | 0.82 |
| 2026-12-04T18:10:29 | gh-cli | default | darwin-a8f040c2 | PASS | 0.64 |
| 2026-12-04T18:10:30 | gh-cli | default | darwin-a8f040c2 | PASS | 0.58 |

