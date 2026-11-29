# Hugo start runs the server in the background, with drafts included

**Trigger:** When the operator types `/hugo start`, or asks for the Hugo server to be started

**`/hugo start` runs `hugo server -D` in the background, and saves its process ID in the local directory.** `-D` includes the draft pages. The act is the package's `hugo.sh`, run from the project root: `slasher/system/ext/hugo/hugo.sh start`. The process ID is saved in `hugo/server.pid`, and the server's output in `hugo/server.log`, in the project's local directory. That directory's `.gitignore` leaves both out of git. Report the address the script prints, `http://localhost:1313/`.

**One server runs at a time.** Where the server this project started is still running, the script starts no second one and says so. Where Hugo is not installed, it says so and stops. Report its message.

**Why:** a server run in the foreground holds the command until it ends, and the agent's command cannot wait on it. The saved process ID is what lets `/hugo stop` end this server and no other.

**How to apply:** on `/hugo start`, run the script from the project root, and report the address it printed.

---

Authored by Scott Bellware on Sun Nov 29 2026 at 15:37:51 PT
