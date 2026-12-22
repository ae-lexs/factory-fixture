#!/bin/sh
# README.md has fixture 5's line exactly once, under the Fixture lines heading
# (#9). Run by `make test`, like every tests/*.test.sh.
set -eu
line='- fixture 5: the self-contained prompt run, on main (factory#215)'

fail() { echo "fixture-5: $1" >&2; exit 1; }

[ -e README.md ] || fail "README.md is missing"
[ -f README.md ] || fail "README.md is not a regular file"
[ -r README.md ] || fail "README.md can't be read"
[ -s README.md ] || fail "README.md is empty"
grep -qxF '## Fixture lines' README.md || fail "README.md has no '## Fixture lines' heading"

# Count the line inside the section only: from its heading to the next one.
count="$(awk -v line="$line" '
  /^##? / { in_section = ($0 == "## Fixture lines"); next }
  in_section && $0 == line { n++ }
  END { print n + 0 }' README.md)" || fail "awk can't read README.md"
[ "$count" = 1 ] || fail "expected 1 line '$line' under '## Fixture lines', found $count"
echo "fixture-5: line present"
