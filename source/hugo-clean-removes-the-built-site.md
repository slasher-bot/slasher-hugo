# Hugo clean removes the built site

**Trigger:** When the operator types `/hugo clean`, or asks for the built Hugo site to be removed

**`/hugo clean` removes `docs/` and `resources/_gen/` from the project root.** `docs/` holds the built site, and `resources/_gen/` holds the files Hugo generates, such as resized images. The act is the package's `hugo.sh`, run from the project root: `slasher/system/ext/hugo/hugo.sh clean`. It removes nothing else. Report what it printed.

**Why:** a page the site no longer builds stays in `docs/` until it is removed, since a build writes files and deletes none.

**How to apply:** on `/hugo clean`, run the script from the project root, and report what it printed.

---

Authored by Scott Bellware on Sun Nov 29 2026 at 15:37:51 PT
