#!/bin/sh
# Usage:
#
#   test/automated/commit-not-draft.sh
#
# Run from the repository root.
set -e

# Hugo
#   Commit, where the article is not a draft

# Controls -------------------------------------------------------------------

. test/automated/controls.sh

control_article="content/posts/some-article.md"
mkdir -p "$project/content/posts"
cat > "$project/$control_article" <<'ARTICLE'
---
title: some title
date: 2026-01-01T00:00:00-08:00
---
ARTICLE

control_contents=$(cat "$project/$control_article")

# Actuation ------------------------------------------------------------------

output=$(hugo_command commit "$control_article")

# Leaves the article unchanged ---------------------------------------------------

[ "$(cat "$project/$control_article")" = "$control_contents" ] || fail "Leaves the article unchanged" "found:" "$(cat "$project/$control_article")"

# Says the article is not a draft ------------------------------------------------

case $output in
  *"not a draft"*) ;;
  *) fail "Says the article is not a draft" "found:" "$output" ;;
esac

echo "0 failed, 0 aborted"
