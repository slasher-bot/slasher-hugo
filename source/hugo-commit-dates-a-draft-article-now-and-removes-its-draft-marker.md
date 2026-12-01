# Hugo commit dates a draft article now and removes its draft marker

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


## History

Until Tue Dec 1 2026, later that day, this command was `/hugo stage`, and this rule was hugo-stage-dates-a-draft-article-now-and-removes-its-draft-marker.

Until Tue Dec 1 2026 this command was `/hugo ready`, and this rule was hugo-ready-dates-a-draft-article-now-and-removes-its-draft-marker.

---

Authored by Scott Bellware on Mon Nov 30 2026 at 20:39:23 PT
Changed by Scott Bellware on Tue Dec 1 2026 at 09:56:00 PT
Changed by Scott Bellware on Tue Dec 1 2026 at 09:58:25 PT
Changed by Scott Bellware on Tue Dec 1 2026 at 10:52:36 PT
