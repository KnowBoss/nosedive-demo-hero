---
name: build
description: Build a feat. Jumps each goal under the feat, makes the code changes it asks for in the app repos, and lands them. Use when asked to build a feat.
---

# Build a feat

Building does the goals that shaping left under a feat. Each goal names the spec version it builds in `meta.spec`, and its `## Brief` lists what the code lacks.

Run every command from the hero's root, the folder holding `.nosedive/`. `<feat>` is the feat's name or quid, for example `health-page`.

## 1. Find the goals

```sh
FEAT=$(basename "$(grep -l '^name: <feat>$' kb/*.md)" .md)
nosedive version "$FEAT"
```

`FEAT` is the feat's quid, since crud takes quids, not names. Each line starting `implements <version>: goal <name> (<quid>)` is a goal to build; the quid in brackets at the end of that line is the goal's.

- If there are none, say `<feat> is built: nothing under it is left to build`, and stop. (If the output shows `older` lines and no `implements` line, the spec changed since it was shaped: say so, and that it needs shaping first.)

## 2. Build each goal, one at a time

For each goal, set `GOAL` to its quid from step 1 and keep `FEAT` as it is:

```sh
GOAL=<goal quid>
nosedive jump "$GOAL"
```

Jump also mints a dive for this attempt. Its output labels the dive `dive` and labels the goal you jumped `feat`, because the goal is what the dive works on. Neither is the feat from step 1: `FEAT` is still the feat, `GOAL` is still the goal, and the dive is never dropped by this skill. Jump checks each repo the goal scopes out under `workspace/`, on a branch for this dive, and prints each checkout's path. It ends by saying to do the work; this skill says when to land.

If you can hand work to a subagent, give it the goal's path and the checkout paths, and have it do the rest of this step and report back. Otherwise do it yourself:

- Read `nosedive crud --read "$GOAL"` for what to change, and `nosedive crud --read "$FEAT"` for its `## Spec`, which the result must meet.
- Change the code in the checkouts. Keep each change small and in the style of the code around it.
- Check what you can without a network: `python3 -m py_compile app.py` in the backend, and read the frontend change over again.
- Commit in each checkout you changed: `git -C workspace/<repo> add -A && git -C workspace/<repo> commit -m "<what changed>"`.

Then land it, which pushes each checkout's work to the goal's work branch for review and records the dive in the hero:

```sh
nosedive land
```

## 3. Drop each landed goal

A goal is dropped once its dive lands. Record what it built under the feat, then drop the goal, using the same `FEAT` and `GOAL`:

```sh
nosedive crud "$FEAT" --section:Dropped."$GOAL" - <<'BUILT'
Built spec <version> on work/<branch>, in <the repos it changed>.
BUILT
nosedive crud --drop "$GOAL"
git push
```

Then `nosedive version "$FEAT"` must show no `implements` line for this version; if it still does, the goal was not dropped. The goal is dropped after its dive landed, so these commits are only on your checkout until `git push` puts them on the hero's trunk.

## 4. Report

Say `<feat> is built to spec <version>`, and name each work branch the code is on.
