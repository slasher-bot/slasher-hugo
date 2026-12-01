#!/bin/sh
# Usage:
#
#   test/automated/new-existing.sh
#
# Run from the repository root.
set -e

# Hugo
#   New, where the article file already exists

# Controls -------------------------------------------------------------------

. test/automated/controls.sh

control_name="some-article"
mkdir -p "$project/content/posts"
echo "some text" > "$project/content/posts/$control_name.md"

# Actuation ------------------------------------------------------------------

status=0
output=$(hugo_command new "$control_name" 2>&1) || status=$?

# Fails ----------------------------------------------------------------------

[ "$status" -ne 0 ] || fail "Fails"

# Leaves the article unchanged ---------------------------------------------------

[ "$(cat "$project/content/posts/$control_name.md")" = "some text" ] || fail "Leaves the article unchanged"

# Does not run Hugo ----------------------------------------------------------------

[ ! -s "$arguments" ] || fail "Does not run Hugo" "found:" "$(cat "$arguments")"

echo "0 failed, 0 aborted"
