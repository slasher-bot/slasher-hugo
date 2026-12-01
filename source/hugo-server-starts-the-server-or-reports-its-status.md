# Hugo server starts the server, or reports its status where it runs

**Trigger:** When the operator types `/hugo server` with no subcommand, or with words that are not one of its subcommands

**A bare `/hugo server` starts the server where none runs, and reports its status where one does.** Starting is what `/hugo server start` does, under the hugo-server-start-runs-the-server-in-the-background-with-drafts-included rule. Reporting is what `/hugo server status` does, under the hugo-server-status-reports-whether-the-server-runs-and-its-address rule. The act is the package's `hugo.sh`, run from the project root: `slasher/system/ext/hugo/hugo.sh server`. It decides which, from the saved process ID. Report what it printed.

**Its subcommands are `start`, `stop`, and `status`.** Where the words after `/hugo server` are not one of them, do not guess. Ask which is meant, through the selection interface, with the three as options. Where the words say what is meant in other terms, as *restart*, put the reading to the operator through the selection interface before acting.

**As the engineer later stated it:** The "/hugo start" command should be changed to "/hugo server start", and the "/hugo stop" command should be changed to "/hugo server stop". "/hugo server status" says whether it's running, and prints the host address (including the port). If the command entered is "/hugo server", the server is started unless it's already running. If the server is already running, "/hugo server" does "/hugo server status". If necessary, the selection UI is used to clarify the intent of "/hugo server"

**Why:** starting the server and asking where it is are the two things the operator most often wants, and the state of the server says which is meant. A server already running needs no second one, so the status is the useful answer.

**How to apply:** on a bare `/hugo server`, run the script from the project root, and report what it printed. On words that are not a subcommand, ask which is meant.

---

Authored by Scott Bellware on Tue Dec 1 2026 at 11:56:09 PT
