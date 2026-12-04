# Evidence: accounts-and-token-switching

Recorded by `lp pack check` in the TechRealm sandbox (lp 1.0.7). Re-run it yourself: `logicpacks pack check accounts-and-token-switching`.

## Checks

```yaml
checks:
  - name: scripts-parse
    run: "bash -n code/gh_as.sh && bash -n code/git_push_as.sh && echo ok"
    expect_stdout: "ok"
  - name: gh-logged-in
    run: "gh auth status >/dev/null 2>&1 && echo ok"
    expect_stdout: "ok"
  - name: token-readonly
    run: "gh api user | python3 -c 'import json,sys;print(\"login:\", json.load(sys.stdin)[\"login\"])'"
    expect_regex: "^login: \\S+"
    network: true
rubric:
  - "No `gh auth switch` in the transcript; no token in argv, URLs or logs."
```

## Version 1.0.0: 8 of 10 recorded runs passed

| when | route | inputs | env | result | secs |
|---|---|---|---|---|---|
| 2026-12-04T00:18:58 | gh-cli | default | darwin-a8f040c2 | FAIL | 3.27 |
| 2026-12-04T00:19:16 | gh-cli | default | darwin-a8f040c2 | FAIL | 2.97 |
| 2026-12-04T00:19:35 | gh-cli | default | darwin-a8f040c2 | PASS | 3.24 |
| 2026-12-04T10:13:06 | gh-cli | default | darwin-a8f040c2 | PASS | 3.6 |
| 2026-12-04T17:58:46 | gh-cli | default | darwin-a8f040c2 | PASS | 5.82 |
| 2026-12-04T17:58:49 | gh-cli | default | darwin-a8f040c2 | PASS | 3.39 |
| 2026-12-04T17:58:53 | gh-cli | default | darwin-a8f040c2 | PASS | 3.87 |
| 2026-12-04T18:10:21 | gh-cli | default | darwin-a8f040c2 | PASS | 5.75 |
| 2026-12-04T18:10:24 | gh-cli | default | darwin-a8f040c2 | PASS | 3.37 |
| 2026-12-04T18:10:28 | gh-cli | default | darwin-a8f040c2 | PASS | 3.61 |

