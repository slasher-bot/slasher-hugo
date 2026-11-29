# Hugo publish builds, commits, and pushes after the operator approves

**Trigger:** When the operator types `/hugo publish`, or asks for the Hugo site to be published

**As the operator stated it:** The "/hugo publish" command should: build, commit, and push. The push requires user approval. The commit does not.

**`/hugo publish` builds the site to `docs/`, and commits `docs/` on the current branch, with no question.** The act is the package's `hugo.sh`, run from the project root: `slasher/system/ext/hugo/hugo.sh publish`. The commit holds only `docs/`, and its subject is *Site is built*. The project's other changes stay uncommitted. Where the built site has not changed, the script makes no commit and says so. Then push nothing, and stop. Where Hugo is not installed, the script says so and stops. Report its message.

**The commit is this rule's exception to the `git` package's commit question.** Typing `/hugo publish` is the operator's request for the commit. The suite does not run first, because the commit holds the built site and no code.

**The push waits for the operator's approval, every time.** After the commit, ask through the selection interface whether to push the current branch, with the options *Push* and *Do not push*. On *Push*, push as the `git` package's `/push` pushes: the current branch only, to its upstream, never forced. Unattended work does not skip the question.

**Why:** a push publishes the site to everyone who reads it, and cannot be taken back. The commit changes only the project's own history, and the operator asked for it by typing the command.

**How to apply:** on `/hugo publish`, run the script from the project root, and report the commit it printed. Then ask *Push* or *Do not push*, and push only on *Push*.

---

Authored by Scott Bellware on Sun Nov 29 2026 at 15:37:51 PT
