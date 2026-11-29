#!/bin/sh
# Usage:
#
#   test/automated/stop-not-running.sh
#
# Run from the repository root.
set -e

# Hugo
#   Stop, where no server is running

# Controls -------------------------------------------------------------------

. test/automated/controls.sh

sleep 300 &
other=$!

# Actuation ------------------------------------------------------------------

output=$(hugo_command stop)

# Says that no server is running -----------------------------------------------

case $output in
  *"No Hugo server"*) ;;
  *) kill "$other" 2>/dev/null; fail "Says that no server is running" "found:" "$output" ;;
esac

# Ends no other process --------------------------------------------------------

kill -0 "$other" 2>/dev/null || fail "Ends no other process"
kill "$other"

echo "0 failed, 0 aborted"
