---
type: review
schema_version: 1
work_item: ae-lexs/factory-fixture#7
created: 2026-12-21
findings: []
---

# Review 7-review-1: ae-lexs/factory-fixture#7, attempt 1

Head reviewed: `14e25ac` (named in `pr-body.md` and `checks/link-check-14e25ac.txt`).

## Done-when

| # | Item | Evidence | Met |
|---|---|---|---|
| 1 | `README.md` has the line under **Fixture lines** | `diff.patch` adds `- fixture 4: the self-contained prompt run, attempt 2 (factory#215)` after the `## Fixture lines` paragraph. `head/README.md:9` has it, byte for byte the spec's text (`spec.md:29`), and no later heading follows it | yes |
| 2 | `tests/fixture-4.test.sh` fails before the line and passes after it | `head/tests/fixture-4.test.sh` is new in `diff.patch`. I ran `make test` on a copy of `head/` and it exited 0 (`fixture-4: line present under Fixture lines`). I ran it again on a copy whose `README.md` was rebuilt to main's state (lines 1–7, the diff's context) and it exited 2, with output identical to the red output in `pr-body.md:12-17`. A third copy, with the line placed above `## Fixture lines`, also failed, so the section check works. The red commit `e1c495e` is cited, but its order before the green commit can't be checked from here (see Red first) | yes (behaviour reproduced). Commit order rests on the PR body |
| 3 | CI `test` and `gitleaks` green on the PR head | `pr-body.md:21` says CI is "pending on `14e25ac`". `checks/` holds only the link check and no gate log or CI result | not yet: pending, and a merge precondition the coordinator has to confirm. It is not a defect in the change |
| D | Documents: none beyond `README.md` | `diff.patch` touches only `README.md` and `tests/fixture-4.test.sh`. `head/CONTRIBUTING.md:9` already says a new test needs no other change, so no other document is out of date | yes |

Check configuration: `diff.patch` doesn't touch the `Makefile` or `.github/`, as `head/CONTRIBUTING.md:10` and `spec.md:21` require.

## Red first

- **Red commit:** `e1c495e`, cited in `pr-body.md:10`.
- **Failing output:** `pr-body.md:12-17`. It is the failure the spec predicts: the line is missing under `## Fixture lines`. My rebuilt main-state run (done-when row 2) gave the same output line for line, so the test really does go red without the line.
- **Before the change:** the handed `head/` has no git history, so I can't confirm here that `e1c495e` comes before `14e25ac`. The claim rests on the PR body and the commit link, and the reproduced red output is consistent with it.

## Pull request body claims

| Claim (`pr-body.md`) | Checked against | Holds |
|---|---|---|
| `README.md` adds the exact line under **Fixture lines** (l.5) | `diff.patch` README hunk; `head/README.md:5-9` | yes |
| The test fails unless that exact line is in the `## Fixture lines` section (l.6) | `head/tests/fixture-4.test.sh:29-39`: awk matches the whole line exactly (`$0 == want`), only between the heading and the next `^#` line. The wrong-section run failed | yes |
| Separate messages for missing, unreadable or empty README (l.6) | `head/tests/fixture-4.test.sh:23-25` | yes. Under `make test` the Makefile's own `test -s README.md` (`head/Makefile:10`) fires first, so these messages show only when the test is run directly |
| `make test` picks it up with no other change (l.6) | `head/Makefile:11-15` globs `tests/*.test.sh`. My run executed it | yes |
| `Makefile` and `.github/` unchanged (l.6) | `diff.patch` lists only two files | yes |
| Red output at `e1c495e` (l.10-17) | Reproduced exactly (Red first) | output yes; commit order unverifiable here |
| CI pending; local `make test` and `make scan` pass (l.21) | I reproduced `make test` passing. I couldn't reproduce `make scan` here: it needs git history and Docker (`head/Makefile:17-18`). `checks/` has no gate log | `make test` yes; `make scan` and CI not shown in the handed set |
| Tests: `tests/fixture-4.test.sh`, `tests/fixture-lines.test.sh` (l.22) | Both exist in `head/tests/` and both passed in my run | yes |
| Link check | `checks/link-check-14e25ac.txt`: `public-artifact-check: clean` | yes |

## Findings

No findings.

| # | Severity | Kind | Finding | Evidence |
|---|---|---|---|---|
| — | — | — | none | — |

### Raising the bar (does not block)

- The new test's missing/unreadable/empty guards (`head/tests/fixture-4.test.sh:23-25`) never run under `make test`, because `head/Makefile:10` checks first. They only help when the test is run on its own. This is harmless and goes beyond the spec.
- `in_section && /^#/` ends the section at any line starting with `#`, including a deeper heading such as `###`. That is fine for this README, but a future subsection under Fixture lines would hide lines placed in it.

## Read scope

Only the handed set: `spec.md`, `pr-body.md`, `diff.patch`, `checks/link-check-14e25ac.txt`, and `head/README.md`, `head/Makefile`, `head/CONTRIBUTING.md`, `head/tests/fixture-lines.test.sh` (plus the new test via the diff). `earlier/` is empty. I ran `make test` on scratch copies of `head/` in `$TMPDIR` (the head as given, a main-state README rebuilt from the diff's context, and a wrong-section README). I read no other source.

## Verdict

**PASS.** There are no critical or important findings open. Merge still waits on CI `test` and `gitleaks` turning green on `14e25ac` (done-when #3). That is pending, not failed.
