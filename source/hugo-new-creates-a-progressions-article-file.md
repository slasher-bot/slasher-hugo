# Hugo new creates a progression's article file

**Trigger:** When the operator types `/hugo new`, or asks for a progression's article file to be created

**`/hugo new [<record>]` creates the article file for a progression, as a draft.** The article's name is the progression record's file name without its datetime prefix and `.md`: the record `2026-11-30T20-00-00Z-the-cart.md` gives the article `content/posts/the-cart.md`. The act is the package's `hugo.sh`, run from the project root with that name: `slasher/system/ext/hugo/hugo.sh new the-cart`. It runs Hugo's own `hugo new content posts/the-cart.md`, so the site's archetype fills the file and marks it a draft. Report the message it prints.

**The record is named as `/work-status` names one.** It may be the progression's row in the last list printed, as `pA`, its datetime prefix, or words from its title. The progression records are in `progressions/`, in the project's local directory, which `slasher/system/foundation/local-directory.sh` prints. Where the identifier names no progression, say so, and create nothing. Where words match more than one, ask which, through the selection interface.

**With no record named, the progression is the one under way.** That is the progression the conversation is on, or, where it is on none, the one progression whose `**State:**` line reads Active. Where none is a candidate, or more than one, ask which, through the selection interface, offering each current progression.

**An article file that already exists is left unchanged.** The script says so, and stops, and Hugo is not run.

**It does not build, commit, or push.** `/hugo commit` takes the draft marker off when the article is done, and `/hugo publish` puts it out.

**Why:** a progression's name already names its subject, so the article takes it, and the file and the record that carries the work can be found from each other.

**How to apply:** on `/hugo new [<record>]`, find the progression record, take its name, run the script from the project root with that name, and report what it printed.

---

Authored by Scott Bellware on Mon Nov 30 2026 at 22:03:20 PT
Changed by Scott Bellware on Tue Dec 1 2026 at 09:58:42 PT
Changed by Scott Bellware on Tue Dec 1 2026 at 10:52:36 PT
