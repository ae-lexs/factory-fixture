# The fixture's checks. Every CI job runs one of these targets, so a local run
# and CI agree. The factory's gate runs `test` and `scan` (factory.yaml).
.PHONY: help test scan

help:
	@echo "make test   README.md is not empty, then every tests/*.test.sh"
	@echo "make scan   Scan the full git history for secrets (gitleaks, in Docker)"

test:
	@test -s README.md && echo "test: README.md present"
	@for t in tests/*.test.sh; do \
		[ -e "$$t" ] || continue; \
		echo "== $$t"; \
		sh "$$t" || exit 1; \
	done

scan:
	scripts/gitleaks-scan.sh history
