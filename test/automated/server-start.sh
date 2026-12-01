#!/bin/sh
# Usage:
#
#   test/automated/server-start.sh
#
# Run from the repository root.
set -e

# Hugo
#   Server start

# Controls -------------------------------------------------------------------

. test/automated/controls.sh

# Actuation ------------------------------------------------------------------

hugo_command server start > /dev/null

pid=$(cat "$project/slasher/local/hugo/server.pid" 2>/dev/null || true)

# Runs Hugo's server with drafts included --------------------------------------

sleep 1
[ "$(cat "$arguments" 2>/dev/null)" = "server -D" ] || fail "Runs Hugo's server with drafts included" "found:" "$(cat "$arguments" 2>/dev/null)"

# Saves the server's process ID in the local directory ---------------------------

[ -n "$pid" ] && kill -0 "$pid" 2>/dev/null || fail "Saves the server's process ID in the local directory" "found:" "$pid"

# Keeps the server's files out of git ------------------------------------------

[ -z "$(git -C "$project" status --porcelain slasher/local)" ] || fail "Keeps the server's files out of git" "found:" "$(git -C "$project" status --porcelain slasher/local)"

echo "0 failed, 0 aborted"
