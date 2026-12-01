#!/bin/sh
# Usage:
#
#   test/automated/commit-publish-date.sh
#
# Run from the repository root.
set -e

# Hugo
#   Commit, where the article has a publish date

# Controls -------------------------------------------------------------------

. test/automated/controls.sh

control_article="content/posts/some-article.md"
mkdir -p "$project/content/posts"
cat > "$project/$control_article" <<'ARTICLE'
---
title: some title
date: 2026-01-01T00:00:00-08:00
publishDate: 2026-01-02T00:00:00-08:00
draft: true
---
ARTICLE

# Actuation ------------------------------------------------------------------

hugo_command commit "$control_article" > /dev/null

article=$(cat "$project/$control_article")

# Sets the publish date to the date it sets --------------------------------------

date=$(printf '%s\n' "$article" | sed -n 's/^date: //p')
publish_date=$(printf '%s\n' "$article" | sed -n 's/^publishDate: //p')

[ -n "$date" ] && [ "$publish_date" = "$date" ] || fail "Sets the publish date to the date it sets" "found:" "$article"

echo "0 failed, 0 aborted"
