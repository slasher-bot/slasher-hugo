#!/bin/sh
# Usage:
#
#   test/automated/server-status.sh
#
# Run from the repository root.
set -e

# Hugo
#   Server status

# Controls -------------------------------------------------------------------

. test/automated/controls.sh

echo 1314 > "$directory/port"
hugo_command server start > /dev/null
pid=$(cat "$project/slasher/local/hugo/server.pid")

# Actuation ------------------------------------------------------------------

output=$(hugo_command server status)

# Says that the server is running, with its process ID ---------------------------

case $output in
  *"running"*"$pid"*) ;;
  *) fail "Says that the server is running, with its process ID" "found:" "$output" ;;
esac

# Prints the address Hugo serves at, with its port -------------------------------

case $output in
  *"http://localhost:1314/"*) ;;
  *) fail "Prints the address Hugo serves at, with its port" "found:" "$output" ;;
esac

echo "0 failed, 0 aborted"
