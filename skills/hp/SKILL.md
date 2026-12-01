---
name: hp
description: Build the site, commit docs/, and push after the operator approves the push. An alias of /hugo publish.
argument-hint: "[help]"
disable-model-invocation: true
---

The operator typed `/hp $ARGUMENTS`. `/hp` is an alias of `/hugo publish`, and does exactly what it does.

1. Where the first word is `help`, print the text of `help.md` in the `hugo` skill's directory, beside this skill's, and do nothing more.
2. Where any other words were typed, say that this command takes none but `help`, and do nothing more.
3. Otherwise, load the rule that governs `/hugo publish`. From the project root, run `slasher/system/foundation/load-rules.sh hugo-publish-builds-commits-and-pushes-after-the-operator-approves`. Follow the rule it prints.
