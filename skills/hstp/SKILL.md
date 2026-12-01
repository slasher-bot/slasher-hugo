---
name: hstp
description: Stop the Hugo server that /hugo start ran. An alias of /hugo stop.
argument-hint: "[help]"
disable-model-invocation: true
---

The operator typed `/hstp $ARGUMENTS`. `/hstp` is an alias of `/hugo stop`, and does exactly what it does.

1. Where the first word is `help`, print the text of `help.md` in the `hugo` skill's directory, beside this skill's, and do nothing more.
2. Where any other words were typed, say that this command takes none but `help`, and do nothing more.
3. Otherwise, load the rule that governs `/hugo stop`. From the project root, run `slasher/system/foundation/load-rules.sh hugo-stop-ends-the-server-this-project-started`. Follow the rule it prints.
