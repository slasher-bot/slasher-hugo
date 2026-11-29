#!/bin/sh
# Usage:
#
#   test/automated/build.sh
#
# Run from the repository root.
set -e

# Hugo
#   Build

# Controls -------------------------------------------------------------------

. test/automated/controls.sh

# Actuation ------------------------------------------------------------------

output=$(hugo_command build)

# Builds the site to docs/ -------------------------------------------------------

[ "$(cat "$arguments" 2>/dev/null)" = "--destination docs" ] || fail "Builds the site to docs/" "found:" "$(cat "$arguments" 2>/dev/null)"

# Writes the site's pages in docs/ -----------------------------------------------

[ -f "$project/docs/index.html" ] || fail "Writes the site's pages in docs/"

echo "0 failed, 0 aborted"
