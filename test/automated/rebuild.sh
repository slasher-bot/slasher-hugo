#!/bin/sh
# Usage:
#
#   test/automated/rebuild.sh
#
# Run from the repository root.
set -e

# Hugo
#   Rebuild

# Controls -------------------------------------------------------------------

. test/automated/controls.sh

mkdir -p "$project/docs"
echo "some removed page" > "$project/docs/some-removed-page.html"

# Actuation ------------------------------------------------------------------

hugo_command rebuild > /dev/null

# Removes a page the site no longer builds -------------------------------------

[ ! -e "$project/docs/some-removed-page.html" ] || fail "Removes a page the site no longer builds"

# Builds the site to docs/ -------------------------------------------------------

[ -f "$project/docs/index.html" ] || fail "Builds the site to docs/"

echo "0 failed, 0 aborted"
