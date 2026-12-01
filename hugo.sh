#!/bin/sh
# Run Hugo, the static site generator, for the site in the project root.
#
# Run from the project root:
#
#   slasher/system/ext/hugo/hugo.sh build      build the site to docs/
#   slasher/system/ext/hugo/hugo.sh clean      remove docs/ and resources/_gen/
#   slasher/system/ext/hugo/hugo.sh rebuild    clean, then build
#   slasher/system/ext/hugo/hugo.sh config     print hugo.yaml, or config.yaml
#   slasher/system/ext/hugo/hugo.sh server start   run the server in the background, drafts included
#   slasher/system/ext/hugo/hugo.sh server stop    end the server server start ran
#   slasher/system/ext/hugo/hugo.sh server status  say whether it runs, and at what address
#   slasher/system/ext/hugo/hugo.sh server         start it, or report its status where it runs
#   slasher/system/ext/hugo/hugo.sh publish    build, then commit docs/
#   slasher/system/ext/hugo/hugo.sh new <name>
#                                              create content/posts/<name>.md from the site's archetype
#   slasher/system/ext/hugo/hugo.sh commit <article>
#                                              date a draft article now, and remove its draft line
#
# publish commits and does not push. The agent asks the operator before the push, under the
# hugo-publish-builds-commits-and-pushes-after-the-operator-approves rule.
set -e

# The server's process ID and its output are kept in the project's local directory, as the
# package's design settled, in hugo/. That directory holds nothing to commit, so it carries a
# .gitignore that leaves all of it out.
if [ -x slasher/system/foundation/local-directory.sh ]; then
  local=$(slasher/system/foundation/local-directory.sh) || exit 1
else
  local=slasher/local
fi
server="$local/hugo"
pid_file="$server/server.pid"

require_hugo() {
  command -v hugo > /dev/null 2>&1 || {
    echo "Hugo is not installed. Install it, as with \`brew install hugo\`, and run this again." >&2
    exit 1
  }
}

running_pid() {
  [ -f "$pid_file" ] || return 1
  pid=$(cat "$pid_file")
  [ -n "$pid" ] && kill -0 "$pid" 2> /dev/null && printf '%s' "$pid"
}

# The address the server is at, read from the line Hugo prints when it starts, so a port Hugo
# moved to, where 1313 was taken, is the one reported.
server_address() {
  sed -n 's|.*Web Server is available at \(http[^ ]*\).*|\1|p' "$server/server.log" 2>/dev/null | tail -1
}

server_status() {
  if pid=$(running_pid); then
    address=$(server_address)
    echo "The Hugo server is running, as process $pid, at ${address:-an address its output in $server/server.log does not yet name}."
  else
    echo "No Hugo server that this project started is running."
  fi
}

server_start() {
  if running_pid > /dev/null; then
    echo "The Hugo server is already running."
    server_status
    return 0
  fi
  require_hugo
  mkdir -p "$server"
  echo '*' > "$server/.gitignore"
  : > "$server/server.log"
  nohup hugo server -D > "$server/server.log" 2>&1 &
  echo $! > "$pid_file"
  # Hugo prints its address once the site is built. Wait for it, briefly.
  tries=0
  while [ -z "$(server_address)" ] && [ $tries -lt 50 ]; do
    sleep 0.1
    tries=$((tries + 1))
  done
  address=$(server_address)
  echo "The Hugo server is running, as process $(cat "$pid_file"), at ${address:-an address not yet printed}. Its output is in $server/server.log."
}

server_stop() {
  if pid=$(running_pid); then
    kill "$pid"
    rm -f "$pid_file"
    echo "The Hugo server, process $pid, is stopped."
  else
    rm -f "$pid_file"
    echo "No Hugo server that this project started is running."
  fi
}

build() {
  require_hugo
  hugo --destination docs
}

clean() {
  rm -rf docs resources/_gen
  echo "Removed docs/ and resources/_gen/."
}

case $1 in
  build)
    build
    ;;

  clean)
    clean
    ;;

  rebuild)
    clean
    build
    ;;

  config)
    for file in hugo.yaml config.yaml; do
      if [ -f "$file" ]; then
        cat "$file"
        exit 0
      fi
    done
    echo "The site has no YAML configuration file. Looked for hugo.yaml and config.yaml in the project root." >&2
    exit 1
    ;;

  server)
    case $2 in
      start) server_start ;;
      stop) server_stop ;;
      status) server_status ;;
      "")
        if running_pid > /dev/null; then
          server_status
        else
          server_start
        fi
        ;;
      *)
        echo "Usage: slasher/system/ext/hugo/hugo.sh server [start|stop|status]" >&2
        exit 1
        ;;
    esac
    ;;

  publish)
    build
    git add -A docs
    if git diff --cached --quiet -- docs; then
      echo "The built site has not changed, so nothing is committed."
      exit 0
    fi
    git commit -q -m "Site is built" -- docs
    echo "The built site is committed: $(git log -1 --format='%h %s')."
    ;;

  new)
    name=$2
    if [ -z "$name" ]; then
      echo "Give the article's name, as some-article, for content/posts/some-article.md." >&2
      exit 1
    fi
    article="content/posts/$name.md"
    if [ -e "$article" ]; then
      echo "$article already exists, so nothing is created." >&2
      exit 1
    fi
    require_hugo
    # Hugo's own command fills the file from the site's archetype, which marks it a draft.
    hugo new content "posts/$name.md" > /dev/null
    echo "$article is created, as a draft."
    ;;

  commit)
    article=$2
    if [ -z "$article" ] || [ ! -f "$article" ]; then
      echo "There is no article file at ${article:-the path given}. Give the article's path from the project root, as content/posts/some-article.md." >&2
      exit 1
    fi
    # The article's front matter is the block between its first line, --- in YAML or +++ in TOML,
    # and the next line that repeats it. A draft carries draft: true, or draft = true in TOML.
    if ! awk 'NR == 1 { if ($0 != "---" && $0 != "+++") exit 1; delimiter = $0; next }
      $0 == delimiter { exit 1 }
      /^draft[[:space:]]*[:=][[:space:]]*true[[:space:]]*$/ { draft = 1; exit }
      END { exit !draft }' "$article"; then
      echo "$article is not a draft, so it is left unchanged."
      exit 0
    fi
    # The current date and time, to the second, with the local offset written as Hugo writes it,
    # -08:00 rather than -0800.
    now=$(date +%Y-%m-%dT%H:%M:%S%z | sed 's/\([0-9][0-9]\)$/:\1/')
    awk -v now="$now" '
      NR == 1 { delimiter = $0; separator = (delimiter == "+++") ? " = " : ": "; print; inside = 1; next }
      inside && $0 == delimiter {
        if (!dated) print "date" separator now
        inside = 0; print; next
      }
      inside && /^draft[[:space:]]*[:=]/ { next }
      inside && /^date[[:space:]]*[:=]/ { print "date" separator now; dated = 1; next }
      inside && /^publishDate[[:space:]]*[:=]/ { print "publishDate" separator now; next }
      { print }
    ' "$article" > "$article.commit"
    mv "$article.commit" "$article"
    echo "$article is committed: its date is $now, and it is no longer a draft. It goes out with the next publish."
    ;;

  *)
    echo "Usage: slasher/system/ext/hugo/hugo.sh build|clean|rebuild|config|server [start|stop|status]|publish|new <name>|commit <article>" >&2
    exit 1
    ;;
esac
