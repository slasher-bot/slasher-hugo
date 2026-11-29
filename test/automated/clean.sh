#!/bin/sh
# Usage:
#
#   test/automated/clean.sh
#
# Run from the repository root.
set -e

# Hugo
#   Clean

# Controls -------------------------------------------------------------------

. test/automated/controls.sh

mkdir -p "$project/docs" "$project/resources/_gen/images"
echo "some page" > "$project/docs/index.html"
echo "some image" > "$project/resources/_gen/images/some-image.png"

# Actuation ------------------------------------------------------------------

hugo_command clean > /dev/null

# Removes the built site in docs/ ----------------------------------------------

[ ! -e "$project/docs" ] || fail "Removes the built site in docs/"

# Removes the files Hugo generates in resources/_gen/ ------------------------

[ ! -e "$project/resources/_gen" ] || fail "Removes the files Hugo generates in resources/_gen/"

# Leaves the project's other files -------------------------------------------

[ -f "$project/some-file" ] || fail "Leaves the project's other files"

echo "0 failed, 0 aborted"
