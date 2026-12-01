---
name: hugo
description: Build, clean, rebuild, serve, stop, or publish the project's Hugo site, print its configuration, start an item's progression and its article, create a progression's article, or commit a draft article to the next publish.
argument-hint: "[build | clean | rebuild | config | server [start | stop | status] | publish | start [<record>] | new [<record>] | commit [<article>] | help]"
disable-model-invocation: true
---

The operator typed `/hugo $ARGUMENTS`.

1. Where the first word is `help`, print the text of `help.md`, in this skill's directory, and do nothing more.
2. Where the first word is a subcommand, load the rule that governs it, and follow the rule it prints. From the project root, run `slasher/system/foundation/load-rules.sh <rule>`:
   - `build`: `hugo-build-builds-the-site-to-docs`
   - `clean`: `hugo-clean-removes-the-built-site`
   - `rebuild`: `hugo-rebuild-cleans-then-builds`
   - `config`: `hugo-config-prints-the-sites-yaml-configuration-file`
   - `server`, with no subcommand or words that are not one: `hugo-server-starts-the-server-or-reports-its-status`
   - `server start`: `hugo-server-start-runs-the-server-in-the-background-with-drafts-included`
   - `server stop`: `hugo-server-stop-ends-the-server-this-project-started`
   - `server status`: `hugo-server-status-reports-whether-the-server-runs-and-its-address`
   - `publish`: `hugo-publish-builds-commits-and-pushes-after-the-operator-approves`
   - `start`: `hugo-start-starts-a-content-progression-for-an-item-and-creates-its-article`
   - `new`: `hugo-new-creates-a-progressions-article-file`
   - `commit`: `hugo-commit-dates-a-draft-article-now-and-removes-its-draft-marker`
3. Where nothing was typed, ask which subcommand is meant, through the selection interface. Ask first for the group: *Build* for `build`, `rebuild`, and `clean`, *Serve* for `server start`, `server stop`, and `server status`, *Articles* for `start`, `new`, and `commit`, and *Publish or configuration* for `publish` and `config`. Then ask within the group selected.
4. Any other first word is not guessed at. Say it is not one of this command's subcommands, and ask which is meant, as a bare `/hugo` asks.
