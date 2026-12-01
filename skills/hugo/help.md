HUGO
  These commands build, serve, and publish the project's Hugo site. Hugo runs
  in the project root, and the site builds to docs/.

  /hugo build                      Build the site to docs/
  /hugo clean                      Remove docs/ and resources/_gen/
  /hugo rebuild                    Clean, then build
  /hugo config                     Print hugo.yaml, or config.yaml
  /hugo server                     Start the server, or, where it runs,
                                   report its status
  /hugo server start               Run the server in the background, with
                                   drafts included, and print its address
  /hstr                            An alias of /hugo server start
  /hugo server stop                Stop the server /hugo server start ran
  /hstp                            An alias of /hugo server stop
  /hugo server status              Say whether the server runs, and its
                                   address, with the port
  /hugo publish                    Build, commit docs/, and push after you
                                   approve the push
  /hp                              An alias of /hugo publish
  /hugo start [<record>]           Start a content progression for an item,
                                   and create its article. With none, the
                                   item under way
  /hugo new [<record>]             Create a progression's article, as a
                                   draft. With none, the one under way
  /hugo commit [<article>]         Commit a draft article to the next
                                   publish: date it now, and remove its
                                   draft marker. With none, asks which
  /hugo help                       Print this command's help

  The server's process ID and output are kept in hugo/, in the project's
  local directory, and are not committed.
