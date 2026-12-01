# Hugo server stop ends the server this project started

**Trigger:** When the operator types `/hugo server stop` or `/hstp`, or asks for the Hugo server to be stopped

**`/hugo server stop` ends the process whose ID `/hugo server start` saved, and removes the saved ID.** Hugo has no command that stops its server. The act is the package's `hugo.sh`, run from the project root: `slasher/system/ext/hugo/hugo.sh server stop`. `/hstp` is its shortcut alias. Where no server this project started is running, the script says so and ends nothing. Report what it printed.

**Do not end a Hugo server by its name.** `pkill -f "hugo server"` ends every Hugo server on the machine, including one another project started.

**As the engineer later stated it:** The "/hugo start" command should be changed to "/hugo server start", and the "/hugo stop" command should be changed to "/hugo server stop". "/hugo server status" says whether it's running, and prints the host address (including the port). If the command entered is "/hugo server", the server is started unless it's already running. If the server is already running, "/hugo server" does "/hugo server status". If necessary, the selection UI is used to clarify the intent of "/hugo server"

**Why:** the process ID names one server, the one this project started. A name matches every server.

**How to apply:** on `/hugo server stop`, run the script from the project root, and report what it printed.


## History

Until Tue Dec 1 2026 this command was `/hugo stop`, and this rule was hugo-stop-ends-the-server-this-project-started.

---

Authored by Scott Bellware on Sun Nov 29 2026 at 15:37:51 PT
Changed by Scott Bellware on Tue Dec 1 2026 at 11:56:09 PT
