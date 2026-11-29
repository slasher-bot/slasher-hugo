#!/bin/sh
# Usage:
#
#   test/automated/config-missing.sh
#
# Run from the repository root.
set -e

# Hugo
#   Config, where the site has no YAML configuration file

# Controls -------------------------------------------------------------------

. test/automated/controls.sh

# Actuation ------------------------------------------------------------------

status=0
output=$(hugo_command config 2>&1) || status=$?

# Fails ----------------------------------------------------------------------

[ "$status" -ne 0 ] || fail "Fails"

# Names the files it looked for ------------------------------------------------

case $output in
  *hugo.yaml*config.yaml*) ;;
  *) fail "Names the files it looked for" "found:" "$output" ;;
esac

echo "0 failed, 0 aborted"
