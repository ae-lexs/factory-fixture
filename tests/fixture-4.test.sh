#!/bin/sh
# README.md has the fixture 4 line under its '## Fixture lines' heading
# (ae-lexs/factory-fixture#7). Run by `make test`, like every tests/*.test.sh.
set -eu
line='- fixture 4: the self-contained prompt run, attempt 2 (factory#215)'

[ -e README.md ] || { echo "fixture-4: README.md is missing" >&2; exit 1; }
[ -r README.md ] || { echo "fixture-4: README.md is unreadable" >&2; exit 1; }
[ -s README.md ] || { echo "fixture-4: README.md is empty" >&2; exit 1; }

# The line must sit in the Fixture lines section: after the heading and
# before the next heading.
if awk -v want="$line" '
	$0 == "## Fixture lines" { in_section = 1; seen = 1; next }
	in_section && /^#/ { in_section = 0 }
	in_section && $0 == want { found = 1 }
	END { exit !(seen && found) }
' README.md; then
	echo "fixture-4: line present under Fixture lines"
else
	echo "fixture-4: README.md has no line '$line' under '## Fixture lines'" >&2
	exit 1
fi
