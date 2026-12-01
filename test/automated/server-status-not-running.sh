#!/bin/sh
# Usage:
#
#   test/automated/server-status-not-running.sh
#
# Run from the repository root.
set -e

# Hugo
#   Server status, where no server is running

# Controls -------------------------------------------------------------------

. test/automated/controls.sh

# Actuation ------------------------------------------------------------------

output=$(hugo_command server status)

# Says that no server is running -----------------------------------------------

case $output in
  *"No Hugo server"*) ;;
  *) fail "Says that no server is running" "found:" "$output" ;;
esac

echo "0 failed, 0 aborted"
