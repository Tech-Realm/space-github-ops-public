# Evidence: github-pages

Recorded by `lp pack check` in the TechRealm sandbox (lp 1.0.7). Re-run it yourself: `logicpacks pack check github-pages`.

## Checks

```yaml
checks:
  - name: scripts-parse
    run: "bash -n code/enable_pages.sh && echo ok"
    expect_stdout: "ok"
  - name: pages-site-up
    run: "curl -fsS -o /dev/null -w '%{http_code}' \"${PAGES_URL:-https://waleedsworld.github.io/open-revisualizer/}\""
    expect_stdout: "200"
    network: true
rubric:
  - "Site renders at 390px and 1440px without broken asset paths."
```

## Version 1.0.0: 9 of 9 recorded runs passed

| when | route | inputs | env | result | secs |
|---|---|---|---|---|---|
| 2026-12-04T00:19:01 | gh-cli | default | darwin-a8f040c2 | PASS | 0.51 |
| 2026-12-04T00:19:37 | gh-cli | default | darwin-a8f040c2 | PASS | 0.23 |
| 2026-12-04T10:13:08 | gh-cli | default | darwin-a8f040c2 | PASS | 0.31 |
| 2026-12-04T17:58:58 | gh-cli | default | darwin-a8f040c2 | PASS | 0.53 |
| 2026-12-04T17:58:58 | gh-cli | default | darwin-a8f040c2 | PASS | 0.33 |
| 2026-12-04T17:58:59 | gh-cli | default | darwin-a8f040c2 | PASS | 0.32 |
| 2026-12-04T18:10:55 | gh-cli | default | darwin-a8f040c2 | PASS | 0.96 |
| 2026-12-04T18:10:56 | gh-cli | default | darwin-a8f040c2 | PASS | 0.65 |
| 2026-12-04T18:10:56 | gh-cli | default | darwin-a8f040c2 | PASS | 0.37 |

