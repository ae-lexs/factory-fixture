---
type: review
schema_version: 1
work_item: ae-lexs/factory-fixture#11
created: 2026-12-22
findings: []
---

# Review 1: ae-lexs/factory-fixture#11

Head reviewed: `4b15387`, as named by `pr-body.md` and `checks/link-check-4b15387.txt`. Runs marked "re-run" were made by this review in a temporary copy of `head/`.

## The spec's done-when

| # | Item | Evidence | Met |
|---|---|---|---|
| 1 | `README.md` has the line under **Fixture lines** | `head/README.md:9` is `- fixture 6: every commit by the agent account (factory#222)`, under the heading at line 5. It is the exact text in `spec.md`, Proposed solution. | Yes |
| 2 | `tests/fixture-6.test.sh` fails before the line and passes after it | Re-run: with the line removed, `make test` fails with "found 0"; on the head it passes. The red commit and its output are in `pr-body.md`, Red first. | Yes |
| 3 | CI `test` and `gitleaks` green on the PR head | No CI result is in the handed set, and `pr-body.md` says CI had not run when it was written. `make test` passes in a re-run; the scan can't be re-run here, because `head/` has no git history. | Not shown: to be confirmed from the PR's check runs before merge |
| D | Documents: none beyond `README.md` | `diff.patch` touches only `README.md` and `tests/fixture-6.test.sh`. `head/CONTRIBUTING.md` says adding a test needs no other change. | Yes |

Item 3 is not a finding: it is a state of the PR's check runs, not of the change, and the body states it openly as pending.

## Red first

- **Red commit:** `13d08c3`, "the test alone, before the line exists" (`pr-body.md`).
- **Failing output:** `fixture-6: expected the line '- fixture 6: every commit by the agent account (factory#222)' once under '## Fixture lines', found 0`, then `make: *** [test] Error 1`.
- **Reproduced:** yes. Removing the line from the head's `README.md` and running `make test` gives the same output. It fails for the missing line, not for a missing file or heading.
- **Before the change:** by the body's account, yes. The handed set has no git history, so neither the order of the commits nor the contents of `13d08c3` were checked directly.

## Claims in the pull request body

| Claim | Check | Holds |
|---|---|---|
| `README.md` gets fixture 6's line under **Fixture lines** | `diff.patch`, `README.md` hunk | Yes |
| The test requires the line exactly once, in that section | Re-run: a duplicate fails with "found 2"; the line under another heading fails with "found 0" | Yes |
| A missing, unreadable, empty or heading-less `README.md` fails with its own message | Re-run of the test script on each of the four cases: each exits 1 with its own message | Yes |
| Those four branches were not exercised by the author | A disclosure; this review exercised all four | Closed by this review |
| Red at `13d08c3`, with the quoted output | See Red first | Output reproduced; commit not seen |
| `make test` passes on `4b15387` | Re-run: exit 0, both tests run | Yes |
| `make scan` passes, 18 commits scanned, no leaks | No gate log or git history in the handed set | Not verifiable here; CI `gitleaks` runs the same target |
| CI not yet run; required checks are `test` and `gitleaks` | `head/.github/workflows/ci.yaml` and `gitleaks.yaml` define both jobs and call them required | Names hold; status not visible here |

`checks/link-check-4b15387.txt` reads `public-artifact-check: clean (1 input(s), 17 patterns)`. The diff does not touch the check configuration (`Makefile`, `.github/`).

## Findings

None.

| Number | Severity | Kind | Finding | Evidence |
|---|---|---|---|---|

**Beyond the spec, not blocking:** under `make test`, a missing or empty `README.md` stops at the `Makefile`'s own `test -s README.md`, before the new test runs. The test's messages for those two cases therefore show only when the script is run directly. The run still fails, so nothing is needed.

## Read scope

Only the handed set: `spec.md`, `pr-body.md`, `diff.patch`, `checks/`, `earlier/` (empty) and `head/`. No link was followed. A directory listing also showed `overlay.json` and `deny.txt` beside the handed set; neither was opened.

## Verdict

**PASS**: no critical or important finding is open. Done-when item 3 (CI `test` and `gitleaks` green on `4b15387`) must still be confirmed from the PR's check runs before merge.
