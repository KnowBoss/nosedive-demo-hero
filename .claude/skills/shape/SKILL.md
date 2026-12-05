---
name: shape
description: Shape a feat. Checks whether the code meets the feat's spec at its current version, and mints a goal for the gap. Use when asked to shape a feat.
---

# Shape a feat

If step 1's script says `Shaping is done`, report that line and stop: run no other command.

Shaping answers one question: does the code meet the feat's `## Spec` as it reads now? When it does not, it leaves a goal under the feat that says what is missing, for the build skill to build. It never changes code.

Run every command from the hero's root, the folder holding `.nosedive/`. `<feat>` is the feat's name, for example `health-page`.

## 1. Check whether there is anything to shape

```sh
.claude/skills/shape/check.sh <feat>
```

- If it prints `spec of <feat> is unchanged at <version>: <goal> plans it. Shaping is done; run nothing else.`, report that line and stop.
- Otherwise its last line is `SHAPE: continue with step 2 (version <version>, feat <feat quid>)`: use that version and quid below. Above it, any `older <version>: goal <name> (<quid>)` lines name goals that planned an earlier version of the spec.

## 2. Check the code on a read-only dive

Plan a dive on the feat, then jump it. The dive copies the feat's scopes, which are read-only, so jump checks each app out at its trunk, under `workspace/`.

```sh
DIVE=$(basename "$(nosedive crud work:dive "Check <feat> against spec <version>" --meta:feat <feat quid> --section:Brief - <<'BRIEF'
Read the code in each checkout and say, for each statement of the feat's Spec, whether the code meets it. Run nothing.
BRIEF
)" .md)
nosedive jump "$DIVE"
```

Run that block as written, in one shell call: `crud` mints the dive once and prints its path, `kb/<dive quid>.md`, which `DIVE` keeps as the quid. Never run a mint twice to see its output; each run mints another doc. `jump` prints each checkout's path. It ends by saying to pack or land only when the pilot asks; this skill says when to land.

If you can hand work to a subagent, give it the brief and the checkout paths, and have it report back. Otherwise do it yourself:

- Read `nosedive crud --read <feat quid>`: its `## Spec` is what the code must do.
- Read the code in each checkout. Do not run it, test it, install anything or change any file.
- For each statement of the spec, decide: met, or not met and what is missing, naming the file.

## 3. Record what you found

`<dive quid>` below is the dive you jumped in step 2: jump's `dive kb/<dive quid>.md` line.

If the code meets every statement, land the dive, then record and drop it, so it no longer counts as open work:

```sh
nosedive land
nosedive crud <feat quid> --section:Dropped.<dive quid> - <<'CHECKED'
Checked spec <version>: met.
CHECKED
nosedive crud --drop <dive quid>
git push
```

Say `<feat> meets spec <version>`, and stop.

If anything is missing, mint one goal for this spec version, while still on the dive. Its brief lists every gap, each with the file to change:

```sh
GOAL=$(basename "$(nosedive crud goal "Build <feat> to spec <version>" --name <feat>-<version> --meta:spec <version> --section:Brief - <<'BRIEF'
- <what is missing>, in <repo>/<file>
BRIEF
)" .md)
nosedive crud "$GOAL" --parent <feat quid>
nosedive crud "$GOAL" --scopes - <<'SCOPES'
<backend repo quid>: { work-branch: work/<feat>-<version> }
<frontend repo quid>: { work-branch: work/<feat>-<version> }
SCOPES
```

The repo quids are the feat's scopes: `nosedive crud <feat quid>` lists them under `scopes`, each a key with `{}` after it. Give the goal only the repos its gaps touch.

The new goal plans the whole spec, so drop each goal from an `older` line in step 1. Record why under the feat first, then drop it:

```sh
nosedive crud <feat quid> --section:Dropped.<old goal quid> - <<'WHY'
Replaced by <new goal name>, which builds spec <version>.
WHY
nosedive crud --drop <old goal quid>
```

Then land the dive, which puts the goal on the hero's trunk, and record and drop the dive, so it no longer counts as open work:

```sh
nosedive land
nosedive crud <feat quid> --section:Dropped.<dive quid> - <<'CHECKED'
Checked spec <version>: gaps planned in <goal name>.
CHECKED
nosedive crud --drop <dive quid>
git push
```

The dive is dropped after it landed, so these commits are only on your checkout until `git push` puts them on the hero's trunk.

Say `spec of <feat> at <version>: <goal name> plans <the gaps>`.
