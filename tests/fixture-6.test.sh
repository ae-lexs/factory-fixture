#!/bin/sh
# README.md has fixture 6's line exactly once in its Fixture lines section
# (#11). Run by `make test`, like every tests/*.test.sh.
set -eu
line='- fixture 6: every commit by the agent account (factory#222)'

fail() { echo "fixture-6: $1" >&2; exit 1; }

[ -f README.md ] || fail "README.md is missing"
[ -r README.md ] || fail "README.md is not readable"
[ -s README.md ] || fail "README.md is empty"
grep -qxF '## Fixture lines' README.md || fail "README.md has no '## Fixture lines' heading"

count="$(awk -v line="$line" '
  /^##? / { inside = ($0 == "## Fixture lines"); next }
  inside && $0 == line { n++ }
  END { print n + 0 }' README.md)" || fail "README.md could not be read"

[ "$count" = 1 ] || fail "expected the line '$line' once under '## Fixture lines', found $count"
echo "fixture-6: line present"
