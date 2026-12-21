---
type: review
schema_version: 1
work_item: ae-lexs/factory-fixture#5
created: 2026-12-21
findings: []
---

# Review 5-review-1: ae-lexs/factory-fixture#5, attempt 1

**Change:** "docs: add the third fixture line to the README" · **Head:** `6862bef` (per `pr-body.md` and `checks/link-check-6862bef.txt`) · **Spec:** `../spec.md`

## Done-when

| # | Item | Evidence | Met |
|---|---|---|---|
| 1 | `README.md` has the line under **Fixture lines** | `../diff.patch` lines 9-10 add `- fixture 3: the self-contained prompt run (factory#215)` after `## Fixture lines`; `../head/README.md:9` holds it, and no other `## ` heading follows it. The text matches `../spec.md:29` exactly. | yes |
| 2 | `tests/fixture-3.test.sh` fails before the line and passes after it | `../diff.patch` lines 11-29 add the test. I ran `make test` on copies of `../head/` (scratch output `r5.Y8Gj/out.txt`). On the head as given, it exits 0 with `fixture-3: line present`. With the line removed, it exits 2 with `fixture-3: README.md has no '- fixture 3: ...' line under '## Fixture lines'`, the same as the red output in `../pr-body.md:12-17`. With the line moved under a later `## Other` heading, it also fails, so the check is limited to the section. | yes (reproduced; see Red first for what can't be checked) |
| 3 | CI `test` and `gitleaks` green on the PR head | `../pr-body.md:23` says CI is "pending" on `6862bef`. `../checks/` has no CI or gate log, only the link check. Both jobs are required status checks on `main` (`../head/.github/workflows/ci.yaml:1`, `../head/.github/workflows/gitleaks.yaml:3`), so merging is blocked until they are green. | not yet; branch protection enforces it at merge, and this review can't confirm it |
| D | Documents: none beyond `README.md` | The diff touches only `README.md` and `tests/fixture-3.test.sh`. `CONTRIBUTING.md:9` says a new `tests/NAME.test.sh` needs no other change, and the `Makefile` is unchanged (`../head/Makefile:11-15` loops over `tests/*.test.sh`). No document is out of date. | yes |

## Red first

- **Red commit:** `25a0688`, per `../pr-body.md:10`. Its failing output (`../pr-body.md:12-17`) is the output the spec predicts at `../spec.md:41`.
- **Reproduced:** when I remove the README line from a copy of `../head/`, `make test` prints that output byte for byte and fails (exit 2).
- **Order:** the body puts `25a0688` (red) before `6862bef` (green). The handed set has no git history (`../head/` is a tree only), so I could not check the commits themselves or their order. This is not a finding, because the failure is reproducible from the head's own test.

## Claims in the pull request body

| Claim (`../pr-body.md`) | Against the diff | Holds |
|---|---|---|
| Adds the exact line under **Fixture lines** (l.5) | `../diff.patch:10`; `../head/README.md:9` | yes |
| The test checks for the exact line between `## Fixture lines` and the next `## ` heading (l.6) | `../diff.patch:27-28`: an awk section extract, then `grep -qxF`. The misplaced-line run fails. | yes |
| The test fails with its own message if README.md is missing, unreadable, empty, or has no heading (l.6) | `../diff.patch:22-25`, one message for each case | yes. Through `make test`, a missing or empty README is caught first by `Makefile:10` (`test -s`); the test's own messages show when it runs alone. |
| `make test` picks the test up with no `Makefile` change (l.6) | The `Makefile` is not in the diff; its loop runs it (`../head/Makefile:11-15`) | yes |
| Red `25a0688` with the quoted output, then green `6862bef` (l.10-19) | Output reproduced; commits not visible in the handed set | output yes; commits not checkable |
| CI pending; locally `make test` and `make scan` pass (l.23) | `make test` passes on the head (reproduced). I did not run `make scan` because it needs git history and Docker, and `../head/` has no history. | `make test` yes; `make scan` not checkable |
| Tests: `tests/fixture-3.test.sh`, `tests/fixture-lines.test.sh` (l.24) | Both are in `../head/tests/`, and both pass in the green run | yes |
| Link check | `../checks/link-check-6862bef.txt`: `public-artifact-check: clean` | yes |

## Findings

| # | Severity | Kind | Finding | Evidence |
|---|---|---|---|---|
| none | | | No critical, important or nice-to-have finding. | see above |

**Above the bar (non-blocking):** the new file is mode `100644` (`../diff.patch:12`). That matches the CONTRIBUTING rule that tests run with `sh` (`../head/CONTRIBUTING.md:9`), so nothing needs to change.

## Read scope

- **Read:** only the handed set: `../spec.md`, `../pr-body.md`, `../diff.patch`, `../checks/link-check-6862bef.txt`, and the files under `../head/` (`README.md`, `Makefile`, `CONTRIBUTING.md`, `tests/*.test.sh`, `.github/workflows/*.yaml`).
- **Empty:** `../earlier/`, so there are no earlier reviews.
- **Run:** `make test`, on scratch copies of `../head/` only (as given, with the line removed, and with the line misplaced).
- **Not read:** no source outside the handed set, and no network.

## Verdict

**PASS.** There are no open findings: 0 critical, 0 important, 0 nice-to-have. Done-when items 1, 2 and D are met. Item 3 (CI `test` and `gitleaks` green on `6862bef`) is still pending. The required status checks on `main` block the merge until it is green, and this review can't confirm it.
