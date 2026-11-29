#!/bin/sh
# Usage:
#
#   test/automated/config-older-name.sh
#
# Run from the repository root.
set -e

# Hugo
#   Config, in an older site's config.yaml

# Controls -------------------------------------------------------------------

. test/automated/controls.sh

printf 'title: some older site\n' > "$project/config.yaml"

# Actuation ------------------------------------------------------------------

output=$(hugo_command config)

# Prints the site's config.yaml --------------------------------------------------

[ "$output" = "$(cat "$project/config.yaml")" ] || fail "Prints the site's config.yaml" "found:" "$output"

echo "0 failed, 0 aborted"
