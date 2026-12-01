#!/bin/sh
# Usage:
#
#   test/automated/commit-missing.sh
#
# Run from the repository root.
set -e

# Hugo
#   Commit, where the article file does not exist

# Controls -------------------------------------------------------------------

. test/automated/controls.sh

control_article="content/posts/some-missing-article.md"

# Actuation ------------------------------------------------------------------

status=0
output=$(hugo_command commit "$control_article" 2>&1) || status=$?

# Fails ----------------------------------------------------------------------

[ "$status" -ne 0 ] || fail "Fails"

# Names the file it looked for ---------------------------------------------------

case $output in
  *"$control_article"*) ;;
  *) fail "Names the file it looked for" "found:" "$output" ;;
esac

echo "0 failed, 0 aborted"
