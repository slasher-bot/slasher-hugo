---
name: hstr
description: Run the Hugo server in the background, with drafts included. An alias of /hugo server start.
argument-hint: "[help]"
disable-model-invocation: true
---

The operator typed `/hstr $ARGUMENTS`. `/hstr` is an alias of `/hugo server start`, and does exactly what it does.

1. Where the first word is `help`, print the text of `help.md` in the `hugo` skill's directory, beside this skill's, and do nothing more.
2. Where any other words were typed, say that this command takes none but `help`, and do nothing more.
3. Otherwise, load the rule that governs `/hugo server start`. From the project root, run `slasher/system/foundation/load-rules.sh hugo-server-start-runs-the-server-in-the-background-with-drafts-included`. Follow the rule it prints.
