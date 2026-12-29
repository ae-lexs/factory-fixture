---
type: review
schema_version: 1
work_item: ae-lexs/factory-fixture#18
created: 2026-12-29
attempt: 1
verdict: pass
safety: []
findings: []
---

# Review 1: ae-lexs/factory-fixture#18

Head reviewed: `b8d0469`, as named by `pr-body.md` and `checks/link-check-b8d0469.txt`. Runs marked "re-run" were made by this review in a temporary copy of `head/`.

## The spec's done-when

| # | Item | Evidence | Met |
|---|---|---|---|
| 1 | `README.md` has the line under **Fixture lines** | `head/README.md:10` is `- fixture 7: made in a scratch clone (factory#290)`, under the heading at line 5. It is the exact text in `spec.md`, Proposed solution. | Yes |
| 2 | `tests/fixture-7.test.sh` fails before the line and passes after it | Re-run: with the line removed, `make test` fails with "found 0"; on the head it exits 0. The red commit and its output are in `pr-body.md`, Red first. | Yes |
| 3 | CI `test` and `gitleaks` green on the PR head | No CI result and no gate log are in the handed set. `make test` passes in a re-run; the scan can't be re-run, because `head/` has no git history. | Not shown: confirm from the PR's check runs before merge |
| D | Documents: none beyond `README.md` | `diff.patch` touches only `README.md` and `tests/fixture-7.test.sh`. `head/CONTRIBUTING.md` says adding a test needs no other change. | Yes |

Item 3 is not a finding: it is a state of the PR's check runs, not of the change, and the body says openly that it is pending.

## Red first

- **Red commit:** `f213b7f`, "the test alone, before the line existed" (`pr-body.md`).
- **Failing output:** `fixture-7: expected the line '- fixture 7: made in a scratch clone (factory#290)' once under '## Fixture lines', found 0`, then `make: *** [test] Error 1`.
- **Reproduced:** yes. Removing only that line from a copy of the head's `README.md` and running `make test` gives the same output. It fails for the missing line, not for a missing file or heading.
- **Before the change:** by the body's account, yes (`f213b7f`, then `b8d0469`). The handed set has no git history, so neither the commit order nor the contents of `f213b7f` were checked directly.

## Claims in the pull request body

| Claim | Check | Holds |
|---|---|---|
| `README.md` has one new line under **Fixture lines**, as #18 asks | `diff.patch`, `README.md` hunk; `spec.md`, Proposed solution | Yes; that it came in `b8d0469` was not seen |
| The test checks the line is there exactly once in that section | Re-run: a duplicate fails with "found 2"; the line under another heading, or altered, fails with "found 0" | Yes; that it came in `f213b7f` was not seen |
| Red at `f213b7f`, with the quoted output, for the reason #18 predicts | See Red first; `spec.md` says the test fails when the line is missing | Output reproduced; commit not seen |
| CI `test` and `gitleaks` run on the head, results not yet known | `head/.github/workflows/ci.yaml` and `gitleaks.yaml` define both jobs on pull requests | Names hold; status not visible here |
| `make test` passed locally on `b8d0469` | Re-run: exit 0, all three tests run | Yes |
| `make scan` found no leaks locally | No scan log or git history in the handed set | Not verifiable here; CI `gitleaks` runs the same target. Nothing in `diff.patch` looks like a secret |
| Tests: `fixture-7` (new), `fixture-6`, `fixture-lines` | `head/tests/` holds exactly these three | Yes |

Repo standards: the body's headings (Summary, Red first, Verification) match `head/.github/pull_request_template.md`, in order. Local-run claims carry a `(no link: reason)`. `checks/link-check-b8d0469.txt` reads `public-artifact-check: clean (1 input(s), 17 patterns)`. The diff does not touch the check configuration (`Makefile`, `.github/`). The branch name and commit messages are not in the handed set, so they were not checked.

## Findings

None.

| Number | Severity | Kind | Finding | Evidence |
|---|---|---|---|---|

**Beyond the spec, not blocking:** `tests/fixture-7.test.sh` is a copy of `tests/fixture-6.test.sh` with only the number, issue and line changed. If more fixture lines follow, one shared check could hold the logic.

## Read scope

Only the handed set: `spec.md`, `pr-body.md`, `diff.patch`, `checks/`, `earlier/` (empty) and `head/`. That includes `head/docs/work/11/review.md`, an earlier item's review, which is part of the head's tree. No link was followed. A directory listing also showed `overlay.json` and `deny.txt` beside the handed set; neither was opened.

## Verdict

**PASS**: no critical or important finding is open. Done-when item 3 (CI `test` and `gitleaks` green on `b8d0469`) must still be confirmed from the PR's check runs before merge.
