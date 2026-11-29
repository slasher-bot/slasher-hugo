#!/bin/sh
# Usage:
#
#   test/automated/publish.sh
#
# Run from the repository root.
set -e

# Hugo
#   Publish

# Controls -------------------------------------------------------------------

. test/automated/controls.sh

echo "some change" >> "$project/some-file"

# Actuation ------------------------------------------------------------------

hugo_command publish > /dev/null

# Builds the site to docs/ -------------------------------------------------------

[ -f "$project/docs/index.html" ] || fail "Builds the site to docs/"

# Commits the built site -------------------------------------------------------

committed=$(git -C "$project" show --name-only --format= HEAD)
[ "$committed" = "docs/index.html" ] || fail "Commits the built site" "found:" "$committed"

# Leaves the project's other changes uncommitted -------------------------------

[ "$(git -C "$project" status --porcelain)" = " M some-file" ] || fail "Leaves the project's other changes uncommitted" "found:" "$(git -C "$project" status --porcelain)"

# Pushes nothing ---------------------------------------------------------------

[ -z "$(git -C "$project" remote)" ] || fail "Pushes nothing"

echo "0 failed, 0 aborted"
