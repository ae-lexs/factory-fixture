#!/bin/sh
# README.md has the Fixture lines heading, under which each fixture work item
# adds its line. Run by `make test`, like every tests/*.test.sh.
set -eu
grep -qxF '## Fixture lines' README.md || { echo "fixture-lines: README.md has no '## Fixture lines' heading" >&2; exit 1; }
echo "fixture-lines: heading present"
