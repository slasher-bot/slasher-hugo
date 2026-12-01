#!/bin/sh
# Usage:
#
#   test/automated/new.sh
#
# Run from the repository root.
set -e

# Hugo
#   New

# Controls -------------------------------------------------------------------

. test/automated/controls.sh

control_name="some-article"

# Actuation ------------------------------------------------------------------

output=$(hugo_command new "$control_name")

# Runs Hugo's new content for the article in posts -------------------------------

[ "$(cat "$arguments" 2>/dev/null)" = "new content posts/$control_name.md" ] || fail "Runs Hugo's new content for the article in posts" "found:" "$(cat "$arguments" 2>/dev/null)"

# Names the article's file --------------------------------------------------------

case $output in
  *"content/posts/$control_name.md"*) ;;
  *) fail "Names the article's file" "found:" "$output" ;;
esac

echo "0 failed, 0 aborted"
