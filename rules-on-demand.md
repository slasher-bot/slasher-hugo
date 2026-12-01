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

# Hugo server start runs the server in the background, with drafts included

Source: system/ext/hugo/source/hugo-server-start-runs-the-server-in-the-background-with-drafts-included.md

Trigger: When the operator types `/hugo server start` or `/hstr`, or asks for the Hugo server to be started

**Trigger:** When the operator types `/hugo server start` or `/hstr`, or asks for the Hugo server to be started

**`/hugo server start` runs `hugo server -D` in the background, and saves its process ID in the local directory.** `-D` includes the draft pages. The act is the package's `hugo.sh`, run from the project root: `slasher/system/ext/hugo/hugo.sh server start`. `/hstr` is its shortcut alias. The process ID is saved in `hugo/server.pid`, and the server's output in `hugo/server.log`, in the project's local directory. That directory's `.gitignore` leaves both out of git. The script waits briefly for the address Hugo prints, and prints it, as `http://localhost:1313/`. Where port 1313 is taken, Hugo serves at another port, and that is the one printed. Report the address.

**One server runs at a time.** Where the server this project started is still running, the script starts no second one, says so, and reports its status. Where Hugo is not installed, it says so and stops. Report its message.

**As the engineer later stated it:** The "/hugo start" command should be changed to "/hugo server start", and the "/hugo stop" command should be changed to "/hugo server stop". "/hugo server status" says whether it's running, and prints the host address (including the port). If the command entered is "/hugo server", the server is started unless it's already running. If the server is already running, "/hugo server" does "/hugo server status". If necessary, the selection UI is used to clarify the intent of "/hugo server"

**Why:** a server run in the foreground holds the command until it ends, and the agent's command cannot wait on it. The saved process ID is what lets `/hugo server stop` end this server and no other.

**How to apply:** on `/hugo server start`, run the script from the project root, and report the address it printed.

# Hugo server starts the server, or reports its status where it runs

Source: system/ext/hugo/source/hugo-server-starts-the-server-or-reports-its-status.md

Trigger: When the operator types `/hugo server` with no subcommand, or with words that are not one of its subcommands

**Trigger:** When the operator types `/hugo server` with no subcommand, or with words that are not one of its subcommands

**A bare `/hugo server` starts the server where none runs, and reports its status where one does.** Starting is what `/hugo server start` does, under the hugo-server-start-runs-the-server-in-the-background-with-drafts-included rule. Reporting is what `/hugo server status` does, under the hugo-server-status-reports-whether-the-server-runs-and-its-address rule. The act is the package's `hugo.sh`, run from the project root: `slasher/system/ext/hugo/hugo.sh server`. It decides which, from the saved process ID. Report what it printed.

**Its subcommands are `start`, `stop`, and `status`.** Where the words after `/hugo server` are not one of them, do not guess. Ask which is meant, through the selection interface, with the three as options. Where the words say what is meant in other terms, as *restart*, put the reading to the operator through the selection interface before acting.

**As the engineer later stated it:** The "/hugo start" command should be changed to "/hugo server start", and the "/hugo stop" command should be changed to "/hugo server stop". "/hugo server status" says whether it's running, and prints the host address (including the port). If the command entered is "/hugo server", the server is started unless it's already running. If the server is already running, "/hugo server" does "/hugo server status". If necessary, the selection UI is used to clarify the intent of "/hugo server"

**Why:** starting the server and asking where it is are the two things the operator most often wants, and the state of the server says which is meant. A server already running needs no second one, so the status is the useful answer.

**How to apply:** on a bare `/hugo server`, run the script from the project root, and report what it printed. On words that are not a subcommand, ask which is meant.

# Hugo server status reports whether the server runs, and its address

Source: system/ext/hugo/source/hugo-server-status-reports-whether-the-server-runs-and-its-address.md

Trigger: When the operator types `/hugo server status`, or asks whether the Hugo server is running or where it is

**Trigger:** When the operator types `/hugo server status`, or asks whether the Hugo server is running or where it is

**`/hugo server status` says whether the server this project started is running, and where.** Where it runs, the script prints its process ID and its address with the port, as `http://localhost:1313/`. The address is read from the line Hugo prints when it starts, in `hugo/server.log` in the project's local directory, so a port Hugo moved to, where 1313 was taken, is the one reported. Where no server this project started is running, the script says so. The act is the package's `hugo.sh`, run from the project root: `slasher/system/ext/hugo/hugo.sh server status`. Report what it printed.

**As the engineer later stated it:** The "/hugo start" command should be changed to "/hugo server start", and the "/hugo stop" command should be changed to "/hugo server stop". "/hugo server status" says whether it's running, and prints the host address (including the port). If the command entered is "/hugo server", the server is started unless it's already running. If the server is already running, "/hugo server" does "/hugo server status". If necessary, the selection UI is used to clarify the intent of "/hugo server"

**Why:** the operator asks where the site is served more often than they start it, and Hugo serves at another port where 1313 is taken. The address Hugo printed is the one that is true.

**How to apply:** on `/hugo server status`, run the script from the project root, and report what it printed.

# Hugo server stop ends the server this project started

Source: system/ext/hugo/source/hugo-server-stop-ends-the-server-this-project-started.md

Trigger: When the operator types `/hugo server stop` or `/hstp`, or asks for the Hugo server to be stopped

**Trigger:** When the operator types `/hugo server stop` or `/hstp`, or asks for the Hugo server to be stopped

**`/hugo server stop` ends the process whose ID `/hugo server start` saved, and removes the saved ID.** Hugo has no command that stops its server. The act is the package's `hugo.sh`, run from the project root: `slasher/system/ext/hugo/hugo.sh server stop`. `/hstp` is its shortcut alias. Where no server this project started is running, the script says so and ends nothing. Report what it printed.

**Do not end a Hugo server by its name.** `pkill -f "hugo server"` ends every Hugo server on the machine, including one another project started.

**As the engineer later stated it:** The "/hugo start" command should be changed to "/hugo server start", and the "/hugo stop" command should be changed to "/hugo server stop". "/hugo server status" says whether it's running, and prints the host address (including the port). If the command entered is "/hugo server", the server is started unless it's already running. If the server is already running, "/hugo server" does "/hugo server status". If necessary, the selection UI is used to clarify the intent of "/hugo server"

**Why:** the process ID names one server, the one this project started. A name matches every server.

**How to apply:** on `/hugo server stop`, run the script from the project root, and report what it printed.

# Hugo start starts a content progression for an item and creates its article

Source: system/ext/hugo/source/hugo-start-starts-a-content-progression-for-an-item-and-creates-its-article.md

Trigger: When the operator types `/hugo start`, or asks for an item's article to be started

**Trigger:** When the operator types `/hugo start`, or asks for an item's article to be started

**`/hugo start [<record>]` starts a content progression for an item, then creates the progression's article.** It does two acts, in this order, each as its own command does it:

1. **Start the progression, as `/content start` does.** Load the content-is-a-progression-without-the-steps-that-serve-only-code rule and the rules it names, and follow them for the item. Put the working-location question through the selection interface. Content is not asked the participation question, a forecast, or the verdict question. The item takes Progression, and the content record and the item name each other.
2. **Create the article, as `/hugo new` does, for the progression just started.** Follow the hugo-new-creates-a-progressions-article-file rule with the new content record. Run the package's `hugo.sh new <name>` in the progression's working location: the branch it switched to, or its worktree. The article is created there, as a draft, so it is written on the progression's branch.

**The record is an item, named as `/work-status` names one.** It may be the item's row in the last list printed, as `i2`, its datetime prefix, or words from its title. Where the identifier names no item, say so, and start nothing. Where words match more than one, ask which, through the selection interface.

**With no record named, the item is the one the conversation is on.** Where the conversation is on none, ask which, through the selection interface, offering the Open items.

**Where the progression cannot be started, create no article.** Where the item already carries a progression, say so, name it, and start nothing. `/hugo new` creates the article for a progression already under way.

**As the engineer stated it:** "/hugo start [<record>]" Starts a progression for the item and creates an article file

**Why:** an article is started from the item that proposes it, and the progression and its article are one start. Starting them together puts the draft on the branch the writing happens on, named for the progression that carries it.

**How to apply:** on `/hugo start [<record>]`, find the item, start a content progression for it as `/content start` does, then create its article as `/hugo new` does, in the progression's working location. Report the progression's ordinal and the article's path.
