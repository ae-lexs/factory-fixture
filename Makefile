# The fixture's checks. Every CI job runs one of these targets, so a local run
# and CI agree. The factory's gate runs `test` and `scan` (factory.yaml).
.PHONY: help test scan

help:
	@echo "make test   The fixture's one test: README.md exists and is not empty"
	@echo "make scan   Scan the full git history for secrets (gitleaks, in Docker)"

test:
	@test -s README.md && echo "test: README.md present"

scan:
	scripts/gitleaks-scan.sh history
