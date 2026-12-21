# The fixture's checks. Every CI job runs one of these targets, so a local run
# and CI agree. The factory's gate runs `test` and `scan` (factory.yaml).
.PHONY: help test scan

help:
	@echo "make test   The fixture's tests: README.md is not empty and has the fixture 2 line"
	@echo "make scan   Scan the full git history for secrets (gitleaks, in Docker)"

test:
	@test -s README.md && echo "test: README.md present"
	@grep -qxF -- '- fixture 2: the self-contained prompt run (factory#215)' README.md \
		|| { echo "test: README.md is missing the fixture 2 line" >&2; exit 1; }
	@echo "test: README.md has the fixture 2 line"

scan:
	scripts/gitleaks-scan.sh history
