# Slasher — ext/hugo

**Repository:** slasher-hugo

Hugo, the static site generator, run for the site in the project root, with the `/hugo` command.

**The repository name is not this package's path flattened**, which is the ordinary rule. It installs at `slasher/system/ext/hugo/` and is published from `slasher-bot/slasher-hugo`, as the Ruby package is published from `slasher-ruby`. The `**Repository:**` line above is what `update-packages.sh` reads instead of deriving the name.

- **Hugo runs in the project root, and the site builds to `docs/`** (`hugo-build-builds-the-site-to-docs`). Every subcommand is the package's `hugo.sh`, run from the project root, as `slasher/system/ext/hugo/hugo.sh build`.
- **`clean` removes `docs/` and `resources/_gen/`, and `rebuild` runs `clean`, then `build`** (`hugo-clean-removes-the-built-site`, `hugo-rebuild-cleans-then-builds`).
- **`config` prints the site's YAML configuration file**, `hugo.yaml`, or `config.yaml` in a site made before Hugo 0.110 (`hugo-config-prints-the-sites-yaml-configuration-file`).
- **`server start` runs `hugo server -D` in the background, `server stop` ends that server and no other, and `server status` says whether it runs and at what address** (`hugo-server-start-runs-the-server-in-the-background-with-drafts-included`, `hugo-server-stop-ends-the-server-this-project-started`, `hugo-server-status-reports-whether-the-server-runs-and-its-address`). A bare `server` starts it, or reports its status where it runs (`hugo-server-starts-the-server-or-reports-its-status`). The server's process ID and output are kept in `hugo/`, in the project's local directory, and are not committed.
- **`publish` builds, commits `docs/`, and pushes only after the operator approves the push** (`hugo-publish-builds-commits-and-pushes-after-the-operator-approves`). The commit needs no question. The push needs one every time.
- **`start [<record>]` starts a content progression for an item, as `/content start` does, then creates its article, as `new` does, on the progression's branch** (`hugo-start-starts-a-content-progression-for-an-item-and-creates-its-article`).
- **`new [<record>]` creates a progression's article, `content/posts/<name>.md`, named for the progression record, with Hugo's own `hugo new content`** (`hugo-new-creates-a-progressions-article-file`). The site's archetype fills it as a draft. An article that already exists is left unchanged.
- **`commit [<article>]` commits a draft article to the next publish. It sets a draft article's `date`, and its `publishDate` where it has one, to the current date and time, and removes its `draft` line** (`hugo-commit-dates-a-draft-article-now-and-removes-its-draft-marker`). An article that is not a draft is left unchanged.

**It needs Hugo.** Install it with `brew install hugo`. A subcommand that runs Hugo says so and stops where it is not installed.

**It is not in the default package set.** A project installs it by name, as in `sh slasher-install default ext/hugo`. It has no dependency.

## Authoring

This package is authored here, not in the Slasher composite. Its rules are written in `source/`, and compiled with the composite's compiler, run from this repository's root:

```
<path to the slasher repository>/compile.sh . system/ext/hugo
```

The automated tests are under `test/automated/`, each run from this repository's root, as `test/automated/build.sh`. A stand-in for Hugo keeps them from needing Hugo or a network port.

## Installing into a project

Install with `git subtree`. It puts the files in your project's `slasher/system/` tree, committed alongside your code:

```
git subtree add  --prefix slasher/system/ext/hugo https://github.com/slasher-bot/slasher-hugo.git master --squash
git subtree pull --prefix slasher/system/ext/hugo https://github.com/slasher-bot/slasher-hugo.git master --squash
```

**Over SSH**, use `git@github.com:slasher-bot/slasher-hugo.git` in place of the address above.

## License

Slasher is licensed under the **Eventide Common Interest License**. It is source-available and free to use. It is not open source in the strict sense, since it does not permit modification. The license text is forthcoming and will be published in `LICENSE`.

---

Authored by Scott Bellware on Sun Nov 29 2026 at 15:37:51 PT
