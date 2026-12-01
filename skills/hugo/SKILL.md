---
name: hugo
description: Build, clean, rebuild, serve, stop, or publish the project's Hugo site, print its configuration, create a progression's article, or commit a draft article to the next publish.
argument-hint: "[build | clean | rebuild | config | start | stop | publish | new [<record>] | commit [<article>] | help]"
disable-model-invocation: true
---

The operator typed `/hugo $ARGUMENTS`.

1. Where the first word is `help`, print the text of `help.md`, in this skill's directory, and do nothing more.
2. Where the first word is a subcommand, load the rule that governs it, and follow the rule it prints. From the project root, run `slasher/system/foundation/load-rules.sh <rule>`:
   - `build`: `hugo-build-builds-the-site-to-docs`
   - `clean`: `hugo-clean-removes-the-built-site`
   - `rebuild`: `hugo-rebuild-cleans-then-builds`
   - `config`: `hugo-config-prints-the-sites-yaml-configuration-file`
   - `start`: `hugo-start-runs-the-server-in-the-background-with-drafts-included`
   - `stop`: `hugo-stop-ends-the-server-this-project-started`
   - `publish`: `hugo-publish-builds-commits-and-pushes-after-the-operator-approves`
   - `new`: `hugo-new-creates-a-progressions-article-file`
   - `commit`: `hugo-commit-dates-a-draft-article-now-and-removes-its-draft-marker`
3. Where nothing was typed, ask which subcommand is meant, through the selection interface. Ask first for the group: *Build* for `build`, `rebuild`, and `clean`, *Serve* for `start` and `stop`, *Articles* for `new` and `commit`, and *Publish or configuration* for `publish` and `config`. Then ask within the group selected.
4. Any other first word is not guessed at. Say it is not one of this command's subcommands, and ask which is meant, as a bare `/hugo` asks.
