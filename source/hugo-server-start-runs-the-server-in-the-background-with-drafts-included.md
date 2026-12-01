# Hugo server start runs the server in the background, with drafts included

**Trigger:** When the operator types `/hugo server start` or `/hstr`, or asks for the Hugo server to be started

**`/hugo server start` runs `hugo server -D` in the background, and saves its process ID in the local directory.** `-D` includes the draft pages. The act is the package's `hugo.sh`, run from the project root: `slasher/system/ext/hugo/hugo.sh server start`. `/hstr` is its shortcut alias. The process ID is saved in `hugo/server.pid`, and the server's output in `hugo/server.log`, in the project's local directory. That directory's `.gitignore` leaves both out of git. The script waits briefly for the address Hugo prints, and prints it, as `http://localhost:1313/`. Where port 1313 is taken, Hugo serves at another port, and that is the one printed. Report the address.

**One server runs at a time.** Where the server this project started is still running, the script starts no second one, says so, and reports its status. Where Hugo is not installed, it says so and stops. Report its message.

**As the engineer later stated it:** The "/hugo start" command should be changed to "/hugo server start", and the "/hugo stop" command should be changed to "/hugo server stop". "/hugo server status" says whether it's running, and prints the host address (including the port). If the command entered is "/hugo server", the server is started unless it's already running. If the server is already running, "/hugo server" does "/hugo server status". If necessary, the selection UI is used to clarify the intent of "/hugo server"

**Why:** a server run in the foreground holds the command until it ends, and the agent's command cannot wait on it. The saved process ID is what lets `/hugo server stop` end this server and no other.

**How to apply:** on `/hugo server start`, run the script from the project root, and report the address it printed.


## History

Until Tue Dec 1 2026 this command was `/hugo start`, and this rule was hugo-start-runs-the-server-in-the-background-with-drafts-included.

---

Authored by Scott Bellware on Sun Nov 29 2026 at 15:37:51 PT
Changed by Scott Bellware on Tue Dec 1 2026 at 11:56:09 PT
