#!/bin/sh
# Usage:
#
#   test/automated/start-running.sh
#
# Run from the repository root.
set -e

# Hugo
#   Start, where the server is already running

# Controls -------------------------------------------------------------------

. test/automated/controls.sh

hugo_command start > /dev/null
pid=$(cat "$project/slasher/local/hugo/server.pid")

# Actuation ------------------------------------------------------------------

output=$(hugo_command start)

# Starts no second server ------------------------------------------------------

[ "$(cat "$project/slasher/local/hugo/server.pid")" = "$pid" ] || fail "Starts no second server"

# Says that the server is running ----------------------------------------------

case $output in
  *"already running"*) ;;
  *) fail "Says that the server is running" "found:" "$output" ;;
esac

echo "0 failed, 0 aborted"
