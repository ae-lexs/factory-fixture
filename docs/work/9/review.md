---
type: review
schema_version: 1
work_item: ae-lexs/factory-fixture#9
created: 2026-12-22
findings: []
---

# Review 9-review-1: ae-lexs/factory-fixture#9, attempt 1

Head: `7d5a4eb`, as named by `pr-body.md` and `checks/link-check-7d5a4eb.txt`. Paths are relative to the handed set. "Reviewer's run" means a run on scratch copies of `head/` made for this review.

## Done-when

| # | Item | Evidence | Met |
|---|---|---|---|
| 1 | `README.md` has the line under **Fixture lines** | `head/README.md:9` is the spec's line, character for character, below the heading at line 5; `diff.patch` adds only that line and a blank one to the README | yes |
| 2 | `tests/fixture-5.test.sh` fails before the line and passes after it | Reviewer's run of `make test`: on the base README (blob `8bc005e`, the diff's base) it fails with "found 0"; on the head README (blob `4418e02`) it passes. The red commit and its output are in `pr-body.md`, Red first | yes |
| 3 | CI `test` and `gitleaks` green on the PR head | No CI result is in the handed set, and `pr-body.md` says CI had not run. `make test`, which the `test` job runs, passes in the reviewer's run; `gitleaks` was not run | not shown: the coordinator must confirm both checks before merge |
| D | Documents: none beyond `README.md` | `diff.patch` touches `README.md` and the new test only; `head/CONTRIBUTING.md` says adding a test needs no other change | yes |

Item 3 is not a finding: it is a state of the PR's check runs, which the change can't show and the body does not claim.

## Red first

- **Red commit:** `1be6174`, cited in `pr-body.md` as the new test committed alone.
- **Failing output:** quoted in `pr-body.md`. The reviewer's run on the exact base README, with the head's test, gave the same four lines.
- **Before the change:** stated by the body, and consistent with the reproduced output. Not confirmed from history: the handed set has no git history, so the commit's content and its order were not seen.

## Claims in the pull request body

| Claim | Check | Result |
|---|---|---|
| `README.md` has fixture 5's line under **Fixture lines** | `diff.patch`, `head/README.md:9` | true |
| The test checks for the line exactly once, inside that section | Reviewer's run: a duplicate gives "found 2"; the line under another heading gives "found 0"; an altered line gives "found 0"; all exit 1 | true |
| It refuses a missing, unreadable or empty README, or one without the heading, each with its own message | Reviewer's run of all four: exit 1, four distinct messages (`head/tests/fixture-5.test.sh:9-13`) | true |
| The red output, with the missing line as the only cause | Reproduced on the base README, which has the heading | true |
| `1be6174` holds the test alone | No git history in the handed set | not checked |
| CI not yet run; the required checks are `test` and `gitleaks` | `spec.md` item 3 and `head/CONTRIBUTING.md` name the same checks | consistent; the run state was not checked |
| `make test` passes on `7d5a4eb` | Reviewer's run on the head's files: both tests pass, exit 0 | true |
| `make scan` passes (15 commits, no leaks) | Needs the git history; `checks/` has no gate log | not checked; CI `gitleaks` covers it |
| The refusals for a missing, unreadable or empty README were not exercised | A disclosed gap; the reviewer's run exercised all three and they work | gap closed by this review |

## Findings

None.

| Number | Severity | Kind | Finding | Evidence |
|---|---|---|---|---|

Also checked: the change does not touch check configuration (`Makefile`, `.github/`), and `checks/link-check-7d5a4eb.txt` is clean.

Beyond the spec, never blocking: no improvements to note.

## Read scope

Only the handed set. `earlier/` is empty, so there are no earlier findings to follow up. A listing of the folder above this one also showed `deny.txt` and `overlay.json`, which are not in the handed set; they were not opened. The links in the documents were not followed.

## Verdict

**PASS**: no critical or important finding is open. Merge still waits on item 3, CI `test` and `gitleaks` green on the PR head.
