#!/bin/sh
# Usage:
#
#   test/automated/commit.sh
#
# Run from the repository root.
set -e

# Hugo
#   Commit

# Controls -------------------------------------------------------------------

. test/automated/controls.sh

control_article="content/posts/some-article.md"
mkdir -p "$project/content/posts"
cat > "$project/$control_article" <<'ARTICLE'
---
title: some title
date: 2026-01-01T00:00:00-08:00
draft: true
---

some text
ARTICLE

today=$(date +%Y-%m-%d)

# Actuation ------------------------------------------------------------------

hugo_command commit "$control_article" > /dev/null

article=$(cat "$project/$control_article")

# Sets the date to the current date and time ------------------------------------

date_line=$(printf '%s\n' "$article" | grep '^date:' || true)

case $date_line in
  "date: ${today}T"[0-9][0-9]:[0-9][0-9]:[0-9][0-9][+-][0-9][0-9]:[0-9][0-9]) ;;
  *) fail "Sets the date to the current date and time" "found:" "$date_line" ;;
esac

# Removes the draft marker -----------------------------------------------------

! printf '%s\n' "$article" | grep -q '^draft' || fail "Removes the draft marker" "found:" "$article"

# Leaves the rest of the article unchanged ---------------------------------------

control_rest='---
title: some title
---

some text'

rest=$(printf '%s\n' "$article" | grep -v '^date:')

[ "$rest" = "$control_rest" ] || fail "Leaves the rest of the article unchanged" "found:" "$rest"

echo "0 failed, 0 aborted"
