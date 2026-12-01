#!/bin/sh
# Usage:
#
#   test/automated/server-stop.sh
#
# Run from the repository root.
set -e

# Hugo
#   Server stop

# Controls -------------------------------------------------------------------

. test/automated/controls.sh

hugo_command server start > /dev/null
pid=$(cat "$project/slasher/local/hugo/server.pid")

# Actuation ------------------------------------------------------------------

hugo_command server stop > /dev/null

# Ends the server --------------------------------------------------------------

sleep 1
! kill -0 "$pid" 2>/dev/null || fail "Ends the server"

# Removes the saved process ID ------------------------------------------------

[ ! -e "$project/slasher/local/hugo/server.pid" ] || fail "Removes the saved process ID"

echo "0 failed, 0 aborted"
