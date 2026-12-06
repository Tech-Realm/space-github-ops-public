# Evidence: clean-leaked-secrets-history

Recorded by `lp pack check` in the TechRealm sandbox (lp 1.0.7). Re-run it yourself: `logicpacks pack check clean-leaked-secrets-history`.

## Checks

```yaml
checks:
  - name: orphan-reset-removes-secret
    run: "bash code/selftest.sh"
    expect_stdout: "history clean"
  - name: gitleaks-present
    run: "gitleaks version"
    expect_regex: "\\d+\\.\\d+"
rubric:
  - "gitleaks on the full history is clean; the owner was told which key leaked (masked) and decided on rotation."
```

## Version 1.0.0: 9 of 9 recorded runs passed

| when | route | inputs | env | result | secs |
|---|---|---|---|---|---|
| 2026-12-04T00:19:00 | gh-cli | default | darwin-a8f040c2 | PASS | 0.63 |
| 2026-12-04T00:19:37 | gh-cli | default | darwin-a8f040c2 | PASS | 0.57 |
| 2026-12-04T10:13:07 | gh-cli | default | darwin-a8f040c2 | PASS | 1.97 |
| 2026-12-04T17:58:52 | gh-cli | default | darwin-a8f040c2 | PASS | 2.44 |
| 2026-12-04T17:58:53 | gh-cli | default | darwin-a8f040c2 | PASS | 1.67 |
| 2026-12-04T17:58:57 | gh-cli | default | darwin-a8f040c2 | PASS | 3.74 |
| 2026-12-04T18:10:34 | gh-cli | default | darwin-a8f040c2 | PASS | 2.67 |
| 2026-12-04T18:10:38 | gh-cli | default | darwin-a8f040c2 | PASS | 3.28 |
| 2026-12-04T18:10:50 | gh-cli | default | darwin-a8f040c2 | PASS | 12.5 |

