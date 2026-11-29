# Hugo config prints the site's YAML configuration file

**Trigger:** When the operator types `/hugo config`, or asks for the Hugo site's configuration

**`/hugo config` prints the site's YAML configuration file, `hugo.yaml`, or `config.yaml` where there is no `hugo.yaml`.** Hugo names the file `hugo.yaml`, and a site made before Hugo 0.110 names it `config.yaml`. Both are looked for in the project root. The act is the package's `hugo.sh`, run from the project root: `slasher/system/ext/hugo/hugo.sh config`. Print the file as the script prints it, in a fenced `yaml` block, with nothing added and nothing left out. Where neither file is there, the script says so. Report its message.

**Why:** the file is what the operator writes and reads. Hugo's own `hugo config` prints every setting with its default, which is not the file.

**How to apply:** on `/hugo config`, run the script from the project root, and print what it printed.

---

Authored by Scott Bellware on Sun Nov 29 2026 at 15:37:51 PT
