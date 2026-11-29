#!/bin/sh
# Usage:
#
#   test/automated/build-without-hugo.sh
#
# Run from the repository root.
set -e

# Hugo
#   Build, where Hugo is not installed

# Controls -------------------------------------------------------------------

. test/automated/controls.sh

# Actuation ------------------------------------------------------------------

status=0
output=$(cd "$project" && PATH="$no_hugo" slasher/system/ext/hugo/hugo.sh build 2>&1) || status=$?

# Fails ----------------------------------------------------------------------

[ "$status" -ne 0 ] || fail "Fails"

# Says that Hugo is not installed --------------------------------------------

case $output in
  *"Hugo is not installed"*) ;;
  *) fail "Says that Hugo is not installed" "found:" "$output" ;;
esac

echo "0 failed, 0 aborted"
