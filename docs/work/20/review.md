---
type: review
schema_version: 1
work_item: ae-lexs/factory-fixture#20
created: 2026-12-29
attempt: 1
verdict: pass
safety: []
findings: []
---

# Review 1: ae-lexs/factory-fixture#20

Head reviewed: `0ed031f`, as named by `pr-body.md` and `checks/link-check-0ed031f.txt`. Runs marked "re-run" were made by this review in a temporary copy of `head/`.

## The spec's done-when

| # | Item | Evidence | Met |
|---|---|---|---|
| 1 | `README.md` has the line under **Fixture lines** | `head/README.md:10` is `- fixture 8: the scratch clone goes at the end (factory#290)`, under the heading at line 5; the text is the one in `spec.md`, Proposed solution | Yes |
| 2 | `tests/fixture-8.test.sh` fails before the line and passes after it | Re-run: with the line removed, `make test` fails with "found 0"; on the head it exits 0. The red commit and its output are in `pr-body.md`, Red first | Yes |
| 3 | CI `test` and `gitleaks` green on the PR head | No CI result is in the handed set, and `pr-body.md` says CI had not run when it was written. `make test` passes in a re-run; the scan was not re-run, because `head/` has no git history | Not shown: confirm from the PR's check runs before merge |
| D | Documents: none beyond `README.md` | `diff.patch` touches only `README.md` and `tests/fixture-8.test.sh`; `head/CONTRIBUTING.md:9` says adding a test needs no other change | Yes |

Item 3 is not a finding: it is a state of the PR's check runs, not of the change, and the body states openly that it is pending.

## Red first

- **Red commit:** `dc3557e` (`pr-body.md`).
- **Failing output:** `fixture-8: expected the line '- fixture 8: the scratch clone goes at the end (factory#290)' once under '## Fixture lines', found 0`, then `make: *** [test] Error 1`.
- **Reproduced:** yes. Removing the line from the head's `README.md` and running `make test` gives the same output, so the test fails for the missing line and not for a missing file or heading.
- **Before the change:** by the body's account, yes: `dc3557e` is red because the line was not there yet, and `0ed031f` adds it. The handed set has no git history, so the commits' order and contents were not checked directly.

## Claims in the pull request body

| Claim | Check | Holds |
|---|---|---|
| `README.md` has one new line under **Fixture lines**, with the quoted text | `diff.patch`, `README.md` hunk: one line added, none removed | Yes |
| The test expects the line exactly once in that section | Re-run: a duplicate fails with "found 2"; the line under another heading, or with altered text, fails with "found 0" | Yes |
| `make test` runs it with no other change | Re-run: `== tests/fixture-8.test.sh` appears; the `Makefile` is not in `diff.patch` | Yes |
| At `dc3557e`, `make test` failed on the new test alone, with the quoted output | Re-run without the line: same output, and `fixture-6` and `fixture-lines` each pass when run directly | Output reproduced; commit not seen |
| CI not yet run; the required checks are `test` and `gitleaks` | `head/.github/workflows/ci.yaml` and `gitleaks.yaml` define both jobs and call them required | Names hold; status not visible here |
| `make test` passes on `0ed031f` | Re-run on `head/`: exit 0, all three tests run | Yes |
| `make scan`: 38 commits scanned, no leaks | No gate log or git history in the handed set; the body marks it as a local run with no link | Not verifiable here; CI `gitleaks` runs the same target |
| Tests: `fixture-8` (new), `fixture-6`, `fixture-lines` | These are the three files in `head/tests/` | Yes |

Repo standards: the body's headings (Summary, Red first, Verification) are those of `head/.github/pull_request_template.md`, in order. The diff does not touch the check configuration (`Makefile`, `.github/`). `checks/link-check-0ed031f.txt` reads `public-artifact-check: clean (1 input(s), 17 patterns)`. The branch name and commit messages are not in the handed set and were not checked.

## Findings

None.

| Number | Severity | Kind | Finding | Evidence |
|---|---|---|---|---|

**Beyond the spec, not blocking:** `tests/fixture-8.test.sh` is a copy of `tests/fixture-6.test.sh` with the number, issue and line changed. If fixture items keep coming, a shared helper would avoid repeating the section-matching code.

## Read scope

Only the handed set: `spec.md`, `pr-body.md`, `diff.patch`, `checks/`, `earlier/` (empty) and `head/`. That includes `head/docs/work/11/review.md`, a review of another item that is part of the head's tree; no evidence here rests on it. No link was followed.

## Verdict

**PASS**: no critical or important finding is open. Done-when item 3 (CI `test` and `gitleaks` green on `0ed031f`) must still be confirmed from the PR's check runs before merge.
