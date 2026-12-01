# Hugo server status reports whether the server runs, and its address

**Trigger:** When the operator types `/hugo server status`, or asks whether the Hugo server is running or where it is

**`/hugo server status` says whether the server this project started is running, and where.** Where it runs, the script prints its process ID and its address with the port, as `http://localhost:1313/`. The address is read from the line Hugo prints when it starts, in `hugo/server.log` in the project's local directory, so a port Hugo moved to, where 1313 was taken, is the one reported. Where no server this project started is running, the script says so. The act is the package's `hugo.sh`, run from the project root: `slasher/system/ext/hugo/hugo.sh server status`. Report what it printed.

**As the engineer later stated it:** The "/hugo start" command should be changed to "/hugo server start", and the "/hugo stop" command should be changed to "/hugo server stop". "/hugo server status" says whether it's running, and prints the host address (including the port). If the command entered is "/hugo server", the server is started unless it's already running. If the server is already running, "/hugo server" does "/hugo server status". If necessary, the selection UI is used to clarify the intent of "/hugo server"

**Why:** the operator asks where the site is served more often than they start it, and Hugo serves at another port where 1313 is taken. The address Hugo printed is the one that is true.

**How to apply:** on `/hugo server status`, run the script from the project root, and report what it printed.

---

Authored by Scott Bellware on Tue Dec 1 2026 at 11:56:09 PT
