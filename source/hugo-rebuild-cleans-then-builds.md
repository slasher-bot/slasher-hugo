# Hugo rebuild cleans, then builds

**Trigger:** When the operator types `/hugo rebuild`, or asks for the Hugo site to be rebuilt

**`/hugo rebuild` runs `clean`, then `build`.** The act is the package's `hugo.sh`, run from the project root: `slasher/system/ext/hugo/hugo.sh rebuild`. The built site in `docs/` then holds only what the site builds now. Report what it printed. Where Hugo is not installed, the clean has already run, and the script says so and stops. Report its message.

**Why:** a build leaves the pages of an earlier build in place. A rebuild is the build with nothing left over.

**How to apply:** on `/hugo rebuild`, run the script from the project root, and report what it printed.

---

Authored by Scott Bellware on Sun Nov 29 2026 at 15:37:51 PT
