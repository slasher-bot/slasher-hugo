# Hugo start starts a content progression for an item and creates its article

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

---

Authored by Scott Bellware on Tue Dec 1 2026 at 12:09:01 PT
