#!/bin/sh
# Usage:
#
#   test/automated/server.sh
#
# Run from the repository root.
set -e

# Hugo
#   Server, with no subcommand

# Controls -------------------------------------------------------------------

. test/automated/controls.sh

# Actuation ------------------------------------------------------------------

output=$(hugo_command server)

pid=$(cat "$project/slasher/local/hugo/server.pid" 2>/dev/null || true)

# Starts the server ------------------------------------------------------------

[ -n "$pid" ] && kill -0 "$pid" 2>/dev/null || fail "Starts the server" "found:" "$output"

# Prints the address Hugo serves at ----------------------------------------------

case $output in
  *"http://localhost:1313/"*) ;;
  *) fail "Prints the address Hugo serves at" "found:" "$output" ;;
esac

echo "0 failed, 0 aborted"
