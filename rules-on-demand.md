# Hugo build builds the site to docs/

Source: system/ext/hugo/source/hugo-build-builds-the-site-to-docs.md

Trigger: When the operator types `/hugo build`, or asks for the Hugo site to be built

**Trigger:** When the operator types `/hugo build`, or asks for the Hugo site to be built

**`/hugo build` builds the site in the project root, and Hugo writes it to `docs/`.** The act is the package's `hugo.sh`, run from the project root: `slasher/system/ext/hugo/hugo.sh build`. It runs `hugo --destination docs`. Report what Hugo printed: the pages built and the time taken. Where Hugo is not installed, the script says so and stops. Report its message, and do nothing more.

**Why:** GitHub Pages can serve a site from a repository's `docs/` folder. Hugo's own default is `public/`, so the destination is named on every build.

**How to apply:** on `/hugo build`, run the script from the project root, and report what it printed.

# Hugo clean removes the built site

Source: system/ext/hugo/source/hugo-clean-removes-the-built-site.md

Trigger: When the operator types `/hugo clean`, or asks for the built Hugo site to be removed

**Trigger:** When the operator types `/hugo clean`, or asks for the built Hugo site to be removed

**`/hugo clean` removes `docs/` and `resources/_gen/` from the project root.** `docs/` holds the built site, and `resources/_gen/` holds the files Hugo generates, such as resized images. The act is the package's `hugo.sh`, run from the project root: `slasher/system/ext/hugo/hugo.sh clean`. It removes nothing else. Report what it printed.

**Why:** a page the site no longer builds stays in `docs/` until it is removed, since a build writes files and deletes none.

**How to apply:** on `/hugo clean`, run the script from the project root, and report what it printed.

# Hugo commit dates a draft article now and removes its draft marker

Source: system/ext/hugo/source/hugo-commit-dates-a-draft-article-now-and-removes-its-draft-marker.md

Trigger: When the operator types `/hugo commit`, or asks for an article to be committed to the next publish

**Trigger:** When the operator types `/hugo commit`, or asks for an article to be committed to the next publish

**`/hugo commit [<article>]` commits a draft article to the next publish: it goes out when the site is next published.** It sets the article's `date` to the current date and time, to the second, with the local offset, as `2026-11-30T20:39:03-08:00`. Where the article's front matter has a `publishDate`, it sets that to the same value. It removes the `draft` line. YAML front matter, between `---` lines, and TOML front matter, between `+++` lines, are both read. The act is the package's `hugo.sh`, run from the project root, with the article's path from there: `slasher/system/ext/hugo/hugo.sh commit content/posts/the-cart.md`. Report the message it prints.

**An article that is not a draft is left unchanged.** Its front matter carries no `draft: true`, or `draft = true` in TOML, so its date is already its release date. The script says so, and changes nothing. Where no file is at the path given, the script says so and stops.

**It does not build, commit, or push.** `/hugo publish` puts the article out with the rest of the site.

**Where no article is named, ask which one, through the selection interface.** Offer each draft under `content/`, by its path.

**As the engineer later stated it:** The "/hugo ready <article>" should be "/hugo ready [<article>]"

**As the engineer later stated it:** Yes, it's "/hugo stage". Release names the article going out, and staging names the step before it, which `/hugo publish` completes.

**As the engineer later stated it:** Change "/hugo stage" to "/hugo commit"

**It makes no git commit.** `/hugo publish` commits the built site and pushes it.

**Why:** a draft's date is the day it was started, and its release is when readers first see it. Setting the date when the draft marker comes off makes the two the same act.

**How to apply:** on `/hugo commit [<article>]`, find the article, or ask which where none is named, run the script from the project root with the article's path, and report what it printed.

# Hugo config prints the site's YAML configuration file

Source: system/ext/hugo/source/hugo-config-prints-the-sites-yaml-configuration-file.md

Trigger: When the operator types `/hugo config`, or asks for the Hugo site's configuration

**Trigger:** When the operator types `/hugo config`, or asks for the Hugo site's configuration

**`/hugo config` prints the site's YAML configuration file, `hugo.yaml`, or `config.yaml` where there is no `hugo.yaml`.** Hugo names the file `hugo.yaml`, and a site made before Hugo 0.110 names it `config.yaml`. Both are looked for in the project root. The act is the package's `hugo.sh`, run from the project root: `slasher/system/ext/hugo/hugo.sh config`. Print the file as the script prints it, in a fenced `yaml` block, with nothing added and nothing left out. Where neither file is there, the script says so. Report its message.

**Why:** the file is what the operator writes and reads. Hugo's own `hugo config` prints every setting with its default, which is not the file.

**How to apply:** on `/hugo config`, run the script from the project root, and print what it printed.

# Hugo new creates a progression's article file

Source: system/ext/hugo/source/hugo-new-creates-a-progressions-article-file.md

Trigger: When the operator types `/hugo new`, or asks for a progression's article file to be created

**Trigger:** When the operator types `/hugo new`, or asks for a progression's article file to be created

**`/hugo new [<record>]` creates the article file for a progression, as a draft.** The article's name is the progression record's file name without its datetime prefix and `.md`: the record `2026-11-30T20-00-00Z-the-cart.md` gives the article `content/posts/the-cart.md`. The act is the package's `hugo.sh`, run from the project root with that name: `slasher/system/ext/hugo/hugo.sh new the-cart`. It runs Hugo's own `hugo new content posts/the-cart.md`, so the site's archetype fills the file and marks it a draft. Report the message it prints.

**The record is named as `/work-status` names one.** It may be the progression's row in the last list printed, as `pA`, its datetime prefix, or words from its title. The progression records are in `progressions/`, in the project's local directory, which `slasher/system/foundation/local-directory.sh` prints. Where the identifier names no progression, say so, and create nothing. Where words match more than one, ask which, through the selection interface.

**With no record named, the progression is the one under way.** That is the progression the conversation is on, or, where it is on none, the one progression whose `**State:**` line reads Active. Where none is a candidate, or more than one, ask which, through the selection interface, offering each current progression.

**An article file that already exists is left unchanged.** The script says so, and stops, and Hugo is not run.

**It does not build, commit, or push.** `/hugo commit` takes the draft marker off when the article is done, and `/hugo publish` puts it out.

**Why:** a progression's name already names its subject, so the article takes it, and the file and the record that carries the work can be found from each other.

**How to apply:** on `/hugo new [<record>]`, find the progression record, take its name, run the script from the project root with that name, and report what it printed.

# Hugo publish builds, commits, and pushes after the operator approves

Source: system/ext/hugo/source/hugo-publish-builds-commits-and-pushes-after-the-operator-approves.md

Trigger: When the operator types `/hugo publish`, or asks for the Hugo site to be published

**Trigger:** When the operator types `/hugo publish`, or asks for the Hugo site to be published

**As the operator stated it:** The "/hugo publish" command should: build, commit, and push. The push requires user approval. The commit does not.

**`/hugo publish` builds the site to `docs/`, and commits `docs/` on the current branch, with no question.** The act is the package's `hugo.sh`, run from the project root: `slasher/system/ext/hugo/hugo.sh publish`. The commit holds only `docs/`, and its subject is *Site is built*. The project's other changes stay uncommitted. Where the built site has not changed, the script makes no commit and says so. Then push nothing, and stop. Where Hugo is not installed, the script says so and stops. Report its message.

**The commit is this rule's exception to the `git` package's commit question.** Typing `/hugo publish` is the operator's request for the commit. The suite does not run first, because the commit holds the built site and no code.

**The push waits for the operator's approval, every time.** After the commit, ask through the selection interface whether to push the current branch, with the options *Push* and *Do not push*. On *Push*, push as the `git` package's `/push` pushes: the current branch only, to its upstream, never forced. Unattended work does not skip the question.

**Why:** a push publishes the site to everyone who reads it, and cannot be taken back. The commit changes only the project's own history, and the operator asked for it by typing the command.

**How to apply:** on `/hugo publish`, run the script from the project root, and report the commit it printed. Then ask *Push* or *Do not push*, and push only on *Push*.

# Hugo rebuild cleans, then builds

Source: system/ext/hugo/source/hugo-rebuild-cleans-then-builds.md

Trigger: When the operator types `/hugo rebuild`, or asks for the Hugo site to be rebuilt

**Trigger:** When the operator types `/hugo rebuild`, or asks for the Hugo site to be rebuilt

**`/hugo rebuild` runs `clean`, then `build`.** The act is the package's `hugo.sh`, run from the project root: `slasher/system/ext/hugo/hugo.sh rebuild`. The built site in `docs/` then holds only what the site builds now. Report what it printed. Where Hugo is not installed, the clean has already run, and the script says so and stops. Report its message.

**Why:** a build leaves the pages of an earlier build in place. A rebuild is the build with nothing left over.

**How to apply:** on `/hugo rebuild`, run the script from the project root, and report what it printed.

# Hugo start runs the server in the background, with drafts included

Source: system/ext/hugo/source/hugo-start-runs-the-server-in-the-background-with-drafts-included.md

Trigger: When the operator types `/hugo start`, or asks for the Hugo server to be started

**Trigger:** When the operator types `/hugo start`, or asks for the Hugo server to be started

**`/hugo start` runs `hugo server -D` in the background, and saves its process ID in the local directory.** `-D` includes the draft pages. The act is the package's `hugo.sh`, run from the project root: `slasher/system/ext/hugo/hugo.sh start`. The process ID is saved in `hugo/server.pid`, and the server's output in `hugo/server.log`, in the project's local directory. That directory's `.gitignore` leaves both out of git. Report the address the script prints, `http://localhost:1313/`.

**One server runs at a time.** Where the server this project started is still running, the script starts no second one and says so. Where Hugo is not installed, it says so and stops. Report its message.

**Why:** a server run in the foreground holds the command until it ends, and the agent's command cannot wait on it. The saved process ID is what lets `/hugo stop` end this server and no other.

**How to apply:** on `/hugo start`, run the script from the project root, and report the address it printed.

# Hugo stop ends the server this project started

Source: system/ext/hugo/source/hugo-stop-ends-the-server-this-project-started.md

Trigger: When the operator types `/hugo stop`, or asks for the Hugo server to be stopped

**Trigger:** When the operator types `/hugo stop`, or asks for the Hugo server to be stopped

**`/hugo stop` ends the process whose ID `/hugo start` saved, and removes the saved ID.** Hugo has no command that stops its server. The act is the package's `hugo.sh`, run from the project root: `slasher/system/ext/hugo/hugo.sh stop`. Where no server this project started is running, the script says so and ends nothing. Report what it printed.

**Do not end a Hugo server by its name.** `pkill -f "hugo server"` ends every Hugo server on the machine, including one another project started.

**Why:** the process ID names one server, the one this project started. A name matches every server.

**How to apply:** on `/hugo stop`, run the script from the project root, and report what it printed.
