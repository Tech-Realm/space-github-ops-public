# Evidence: releases-signed-assets

Recorded by `lp pack check` in the TechRealm sandbox (lp 1.0.7). Re-run it yourself: `logicpacks pack check releases-signed-assets`.

## Checks

```yaml
checks:
  - name: sums-roundtrip
    run: "d=$(mktemp -d) && printf 'a' > $d/app.zip && printf 'b' > $d/app.dmg && bash code/make_sums.sh $d"
    expect_regex: "sums ok \\(2 files\\)"
rubric:
  - "Release page lists assets + SHA256SUMS; a fresh download verifies."
```

## Version 1.0.0: 9 of 9 recorded runs passed

| when | route | inputs | env | result | secs |
|---|---|---|---|---|---|
| 2026-12-04T00:19:01 | gh-cli | default | darwin-a8f040c2 | PASS | 0.1 |
| 2026-12-04T00:19:38 | gh-cli | default | darwin-a8f040c2 | PASS | 0.09 |
| 2026-12-04T10:13:09 | gh-cli | default | darwin-a8f040c2 | PASS | 0.36 |
| 2026-12-04T17:58:58 | gh-cli | default | darwin-a8f040c2 | PASS | 0.21 |
| 2026-12-04T17:58:59 | gh-cli | default | darwin-a8f040c2 | PASS | 0.47 |
| 2026-12-04T17:58:59 | gh-cli | default | darwin-a8f040c2 | PASS | 0.24 |
| 2026-12-04T18:10:56 | gh-cli | default | darwin-a8f040c2 | PASS | 1.03 |
| 2026-12-04T18:10:57 | gh-cli | default | darwin-a8f040c2 | PASS | 0.51 |
| 2026-12-04T18:10:58 | gh-cli | default | darwin-a8f040c2 | PASS | 0.65 |

