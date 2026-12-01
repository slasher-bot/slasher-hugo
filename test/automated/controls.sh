# The controls every test of the hugo package is built from. A test sources this file, from the
# repository root:
#
#   . test/automated/controls.sh
#
# It is sourced, not run, so it carries no shebang and no executable bit.

fail() {
  echo "$1"
  shift
  for line in "$@"; do echo "  $line"; done
  echo "1 failed, 0 aborted"
  exit 1
}

repository=$(pwd)

directory=$(mktemp -d)
# A server a test started is ended, so no test leaves a process behind.
trap 'kill $(cat "$directory"/some-project/slasher/local/hugo/server.pid 2>/dev/null) 2>/dev/null || true; rm -rf "$directory"' EXIT

export GIT_AUTHOR_NAME="some name" GIT_AUTHOR_EMAIL="some-email" GIT_COMMITTER_NAME="some name" GIT_COMMITTER_EMAIL="some-email"

# A stand-in hugo records the arguments it is given. As a server it waits, as Hugo's server does,
# and opens no port. It prints the address line Hugo prints, at port 1313, or at the port the
# file port in the test's directory names, as Hugo does where 1313 is taken. As a build it writes
# one page to the directory its --destination names. As hugo new content, it writes a draft to
# the path under content/ it is given.
stand_in="$directory/bin"
arguments="$directory/arguments"
mkdir -p "$stand_in"
cat > "$stand_in/hugo" <<STANDIN
#!/bin/sh
echo "\$*" >> "$arguments"
if [ "\$1" = server ]; then
  port=\$(cat "$directory/port" 2>/dev/null || echo 1313)
  echo "Web Server is available at http://localhost:\$port/ (bind address 127.0.0.1)"
  exec sleep 300
fi
if [ "\$1" = new ]; then
  mkdir -p "content/\$(dirname "\$3")"
  printf -- '---\ntitle: some title\ndraft: true\n---\n' > "content/\$3"
  exit 0
fi
destination=public
while [ \$# -gt 0 ]; do
  [ "\$1" = --destination ] && destination=\$2
  shift
done
mkdir -p "\$destination"
echo "some page" > "\$destination/index.html"
STANDIN
chmod 755 "$stand_in/hugo"

# A path with no hugo on it, for the case where Hugo is not installed.
no_hugo="$directory/no-hugo"
mkdir -p "$no_hugo"
for command in sh mkdir rm cat kill sleep nohup git dirname basename sed; do
  found=$(command -v "$command") && ln -s "$found" "$no_hugo/$command"
done

project="$directory/some-project"
mkdir -p "$project/slasher/system/ext" "$project/slasher/local"
cp -R "$repository" "$project/slasher/system/ext/hugo"
rm -rf "$project/slasher/system/ext/hugo/.git"
git -C "$project" init -q -b master
echo "some content" > "$project/some-file"
git -C "$project" add -A
git -C "$project" commit -q -m "some commit"

hugo_command() {
  (cd "$project" && PATH="$stand_in:$PATH" slasher/system/ext/hugo/hugo.sh "$@")
}
