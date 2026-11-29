#!/bin/sh
# Usage:
#
#   test/automated/publish-unchanged.sh
#
# Run from the repository root.
set -e

# Hugo
#   Publish, where the built site has not changed

# Controls -------------------------------------------------------------------

. test/automated/controls.sh

hugo_command publish > /dev/null
head=$(git -C "$project" rev-parse HEAD)

# Actuation ------------------------------------------------------------------

output=$(hugo_command publish)

# Makes no commit --------------------------------------------------------------

[ "$(git -C "$project" rev-parse HEAD)" = "$head" ] || fail "Makes no commit"

# Says that the built site has not changed -------------------------------------

case $output in
  *"has not changed"*) ;;
  *) fail "Says that the built site has not changed" "found:" "$output" ;;
esac

echo "0 failed, 0 aborted"
