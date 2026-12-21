# Contributing

This repo is the AI Software Factory's canary: a real `factory run` goes through it before each new factory version is installed. Its work items cost nothing (a line in a file).

- **Branches:** `{type}/{issue}-{slug}`, off `main`.
- **Commits:** Conventional Commits.
- **Pull requests:** every change to `main` goes through one, with the body from `.github/pull_request_template.md`. Squash merge.
- **Checks:** `make test` and `make scan`; CI runs the same targets (`test`, `gitleaks`).
- **Tests:** a test is a file `tests/NAME.test.sh`, run with `sh` from the repo root; it exits non-zero to fail. `make test` runs every one, so adding a test needs no other change.
- **Check configuration:** the `Makefile` and everything under `.github/`. A work item does not change them: a factory run stops the line on a change to either. Changing them is setup, done in its own PR.

## References

- AI Software Factory: https://github.com/ae-lexs/ai-software-factory

## Changelog

- 2026-12-13: created.
- 2026-12-21: tests under `tests/`, and check configuration named (#3).
