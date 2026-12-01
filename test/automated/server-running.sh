#!/bin/sh
# Usage:
#
#   test/automated/server-running.sh
#
# Run from the repository root.
set -e

# Hugo
#   Server, with no subcommand, where the server is already running

# Controls -------------------------------------------------------------------

. test/automated/controls.sh

hugo_command server start > /dev/null
pid=$(cat "$project/slasher/local/hugo/server.pid")

# Actuation ------------------------------------------------------------------

output=$(hugo_command server)

# Starts no second server ------------------------------------------------------

[ "$(cat "$project/slasher/local/hugo/server.pid")" = "$pid" ] || fail "Starts no second server"

# Reports the server's status -----------------------------------------------------

[ "$output" = "$(hugo_command server status)" ] || fail "Reports the server's status" "found:" "$output"

echo "0 failed, 0 aborted"
