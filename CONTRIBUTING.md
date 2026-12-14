# Contributing

This repo is the AI Software Factory's canary: a real `factory run` goes through it before each new factory version is installed. Its work items cost nothing (a line in a file).

- **Branches:** `{type}/{issue}-{slug}`, off `main`.
- **Commits:** Conventional Commits.
- **Pull requests:** every change to `main` goes through one, with the body from `.github/pull_request_template.md`. Squash merge.
- **Checks:** `make test` and `make scan`; CI runs the same targets (`test`, `gitleaks`).

## References

- AI Software Factory: https://github.com/ae-lexs/ai-software-factory

## Changelog

- 2026-12-13: created.
