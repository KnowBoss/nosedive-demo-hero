<!-- BEGIN nosedive managed instructions -->
<!-- nosedive v=2026.12.3-1796338201842 surface=2daf2fb6 -->

This hero runs nosedive core, whose `nosedive help` begins `Usage: nosedive [--at <target>] <action>`. If yours begins `Usage: nosedive <command>`, you have legacy nosedive, whatever else this file says about installing it: stop, run no nosedive command here, and ask the pilot to install nosedive core.

A dropped kb doc is still in git: `git log --all -1 --diff-filter=D --format=%h --name-only -- '*<id>.md'` names the commit that dropped it and its path, and `git show <commit>^:<path>` prints it.

```
Usage: nosedive [--at <target>] <action> [<args>]

core
  crud  Reads, mints and edits kb docs
  dock  Checks out a repo, or a feat's repos, at ~/.nosedive/docks/<this hero>/<name>: a hero or a base on <this hero id>/dock, anything else read-only
  mint  Prints new uuid v7 ids, one per successive millisecond
  next  Lists what is left to do: the open work under the hero's feats, each with when it is done
  pass  Passes a doc through the gates its kind and it link in one sect
  seed  Makes the current git repo a bridge, or brings an existing bridge's setup up to date

nosedive <action> --help for its usages; nosedive --help --more for each cape's version and where it was built from.
```
<!-- END nosedive managed instructions -->
