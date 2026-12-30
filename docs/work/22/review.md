---
type: review
schema_version: 1
work_item: ae-lexs/factory-fixture#22
created: 2026-12-30
attempt: 1
verdict: pass
safety: []
findings: []
---

# Review: ae-lexs/factory-fixture#22, attempt 1

Head: `f95d74b`. Paths are relative to the handed set.

## Done-when

| # | Item | Evidence | Met |
|---|---|---|---|
| 1 | `README.md` has the line under **Fixture lines** | `diff.patch` adds one line to `README.md`; it is identical to the line in `spec.md` (Proposed solution) and sits under `## Fixture lines` in `head/README.md` | yes |
| 2 | `tests/fixture-9.test.sh` fails before the line and passes after it | Run by this review: exit 0 on `head/`; exit 1, "found 0", on a temporary copy of the README without the line. The red commit and its output are in `pr-body.md` | yes |
| 3 | CI `test` and `gitleaks` green on the PR head | No CI result is in the handed set, and `pr-body.md` says the results were not in. The three test scripts pass on `head/` when run directly; the secret scan was not run here | not verified here; must be confirmed on the PR's check runs before merge |
| 4 | The execute session posts `fixture 9: a comment by the execute child` on the pull request | No pull request comments are in the handed set. The spec has the comment's author read by hand after the run, not in the review | not verified here; left to the hand check |
| D | Documents: none beyond `README.md` | `diff.patch` touches only `README.md` and `tests/fixture-9.test.sh`. `head/CONTRIBUTING.md` says adding a test needs no other change | yes |

## Red first

- **Red commit:** `dd8207e`, as cited in `pr-body.md`.
- **Failing output, from the body:** `fixture-9: expected the line '- fixture 9: the child is the agent account on GitHub (factory#296)' once under '## Fixture lines', found 0`, then `make: *** [test] Error 1`.
- **Reproduced:** the head's test against the README without the line gives the same `fixture-9:` message and exit 1. The test fails for the predicted reason.
- **Order:** the body puts the test in `dd8207e` and the line in `f95d74b`. The handed set has no git history, so the order of the commits rests on the body; it was not checked independently.

## Claims in the pull request body

| Claim | Check | Result |
|---|---|---|
| Adds fixture 9's line under **Fixture lines** | `diff.patch`, `head/README.md` | holds |
| Adds `tests/fixture-9.test.sh`, picked up by `make test` with no other change | `head/Makefile` loops over `tests/*.test.sh`; the diff has no `Makefile` or `.github/` change | holds |
| The line is in `f95d74b`, the test in `dd8207e` | No git history handed; the combined diff has both changes | not checked per commit |
| `make test` failed at `dd8207e` because the line was missing; the test's earlier checks had passed | Same message reproduced; in the script the count check comes after the file and heading checks | holds for the failure; the commit itself was not run |
| CI results were not in when the body was written | No CI result in the handed set; the body claims no green result | nothing contradicts it |
| The three named tests pass on `f95d74b` | Each script run with `sh` on `head/`: all exit 0 | holds |
| `make scan` found no leaks | Marked `(no link: local runs)`; not rerun, as it needs the git history. The diff has no secret in it | not reproduced |

The body's headings equal those of `head/.github/pull_request_template.md`, in order. `checks/link-check-f95d74b.txt` reports `clean (1 input(s), 17 patterns)`.

## Findings

| Number | Severity | Kind | Finding | Evidence |
|---|---|---|---|---|
| none | | | | |

Beyond the spec (never blocks): `tests/fixture-9.test.sh` is the same script as `tests/fixture-6.test.sh` but for the number, issue and line. If more fixture lines follow, a shared helper would avoid the copies.

## Read scope

Only the handed set was used. From `head/`, this review read the README, CONTRIBUTING, Makefile, pull request template, workflows and tests; `head/scripts/` and `head/docs/work/11/review.md` were listed but not opened. `earlier/` is empty and `checks/` holds only the link check. `deny.txt` and `overlay.json` appeared in the listing of the folder above; they are not in the handed set and were not opened. The red replay used a temporary copy of the README and the test.

## Verdict

**PASS**: no critical or important finding is open. Items 3 and 4 were not verified by this review and remain pre-merge conditions.
