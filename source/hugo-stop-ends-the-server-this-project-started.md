# Hugo stop ends the server this project started

**Trigger:** When the operator types `/hugo stop`, or asks for the Hugo server to be stopped

**`/hugo stop` ends the process whose ID `/hugo start` saved, and removes the saved ID.** Hugo has no command that stops its server. The act is the package's `hugo.sh`, run from the project root: `slasher/system/ext/hugo/hugo.sh stop`. Where no server this project started is running, the script says so and ends nothing. Report what it printed.

**Do not end a Hugo server by its name.** `pkill -f "hugo server"` ends every Hugo server on the machine, including one another project started.

**Why:** the process ID names one server, the one this project started. A name matches every server.

**How to apply:** on `/hugo stop`, run the script from the project root, and report what it printed.

---

Authored by Scott Bellware on Sun Nov 29 2026 at 15:37:51 PT
