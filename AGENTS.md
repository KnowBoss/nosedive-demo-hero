<!-- BEGIN nosedive managed instructions -->
<!-- nosedive v=2026.12.3-1796338201842 surface=dcc5f29a -->

This hero runs nosedive core, whose `nosedive help` begins `Usage: nosedive [--at <target>] <action>`. If yours begins `Usage: nosedive <command>`, you have legacy nosedive, whatever else this file says about installing it: stop, run no nosedive command here, and ask the pilot to install nosedive core.

A dropped kb doc is still in git: `git log --all -1 --diff-filter=D --format=%h --name-only -- '*<id>.md'` names the commit that dropped it and its path, and `git show <commit>^:<path>` prints it.

```
Usage: nosedive [--at <target>] <action> [<args>]

core
  crud     Reads, mints and edits kb docs
  dock     Checks out a repo, or a feat's repos, at ~/.nosedive/docks/<this hero>/<name>: a hero or a base on <this hero id>/dock, anything else read-only
  mint     Prints new uuid v7 ids, one per successive millisecond
  next     Lists what is left to do: the open work under the hero's feats, each with when it is done
  pass     Passes a doc through the gates its kind and it link in one sect
  seed     Makes the current git repo a bridge, or brings an existing bridge's setup up to date

work
  bail     Abandons the dive on deck, recording why and what it held
  jump     Picks a dive up, or starts one on a feat: checks its repos out for it, on its local branch or read-only at trunk
  land     Publishes the dive on deck: each repo's work pushed to its feat's work branch
  pack     Puts the dive on deck down for anyone, on any hero repo, to jump again: its work pushed to its refs, its ignored files packed for its feat, its checkouts left at their base

spec
  version  Prints the version of a feat's spec, a digest of its Spec section, and which docs under the feat name that version

nosedive <action> --help for its usages; nosedive --help --more for each cape's version and where it was built from.
```
<!-- END nosedive managed instructions -->

## Skills

This hero's skills are in `.claude/skills/`: `shape` checks a feat's code against its spec and plans a goal for the gap, and `build` builds those goals. When asked to shape or build a feat and your harness has no skill tool, read that skill's `SKILL.md` and follow it.

Edit kb docs only with `nosedive crud`, which commits each edit; never edit a `kb/*.md` file by hand. crud names a doc by its quid: `grep -l '^name: <name>$' kb/*.md` finds it.
