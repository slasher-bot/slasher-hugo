# Hugo build builds the site to docs/

**Trigger:** When the operator types `/hugo build`, or asks for the Hugo site to be built

**`/hugo build` builds the site in the project root, and Hugo writes it to `docs/`.** The act is the package's `hugo.sh`, run from the project root: `slasher/system/ext/hugo/hugo.sh build`. It runs `hugo --destination docs`. Report what Hugo printed: the pages built and the time taken. Where Hugo is not installed, the script says so and stops. Report its message, and do nothing more.

**Why:** GitHub Pages can serve a site from a repository's `docs/` folder. Hugo's own default is `public/`, so the destination is named on every build.

**How to apply:** on `/hugo build`, run the script from the project root, and report what it printed.

---

Authored by Scott Bellware on Sun Nov 29 2026 at 15:37:51 PT
