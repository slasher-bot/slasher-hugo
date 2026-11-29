#!/bin/sh
# Usage:
#
#   test/automated/config.sh
#
# Run from the repository root.
set -e

# Hugo
#   Config

# Controls -------------------------------------------------------------------

. test/automated/controls.sh

printf 'title: some site\nbaseURL: https://example.com/\n' > "$project/hugo.yaml"

# Actuation ------------------------------------------------------------------

output=$(hugo_command config)

# Prints the site's hugo.yaml ----------------------------------------------------

[ "$output" = "$(cat "$project/hugo.yaml")" ] || fail "Prints the site's hugo.yaml" "found:" "$output"

echo "0 failed, 0 aborted"
