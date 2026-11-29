HUGO
  These commands build, serve, and publish the project's Hugo site. Hugo runs
  in the project root, and the site builds to docs/.

  /hugo build                      Build the site to docs/
  /hugo clean                      Remove docs/ and resources/_gen/
  /hugo rebuild                    Clean, then build
  /hugo config                     Print hugo.yaml, or config.yaml
  /hugo start                      Run the server in the background, with
                                   drafts included, at http://localhost:1313/
  /hugo stop                       Stop the server /hugo start ran
  /hugo publish                    Build, commit docs/, and push after you
                                   approve the push
  /hugo help                       Print this command's help

  The server's process ID and output are kept in hugo/, in the project's
  local directory, and are not committed.
