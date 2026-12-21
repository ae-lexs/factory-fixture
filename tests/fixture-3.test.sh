#!/bin/sh
# README.md has the fixture 3 line under its Fixture lines heading (#5).
# Run by `make test`, like every tests/*.test.sh.
set -eu
line='- fixture 3: the self-contained prompt run (factory#215)'
[ -f README.md ] || { echo "fixture-3: README.md is missing" >&2; exit 1; }
[ -r README.md ] || { echo "fixture-3: README.md is unreadable" >&2; exit 1; }
[ -s README.md ] || { echo "fixture-3: README.md is empty" >&2; exit 1; }
grep -qxF '## Fixture lines' README.md || { echo "fixture-3: README.md has no '## Fixture lines' heading" >&2; exit 1; }
# Only the lines between '## Fixture lines' and the next '## ' heading count.
section=$(awk '/^## Fixture lines$/ { in_s = 1; next } /^## / { in_s = 0 } in_s' README.md) || { echo "fixture-3: could not read the Fixture lines section" >&2; exit 1; }
printf '%s\n' "$section" | grep -qxF -- "$line" || { echo "fixture-3: README.md has no '$line' line under '## Fixture lines'" >&2; exit 1; }
echo "fixture-3: line present"
