# nosedive-example-hero

A [nosedive](https://github.com/Nosedive-Devex/nosedive) hero repo: the repo pilots work from. It uses two capes, [nosedive-example-cape](https://github.com/Nosedive-Devex/nosedive-example-cape) and [nosedive-work](https://github.com/Nosedive-Devex/nosedive-work), and works [nosedive-example-base](https://github.com/Nosedive-Devex/nosedive-example-base), a repo of data only. A repo is what its `.nosedive/config.yaml` enables: this one has an `id`, a workspace, and one root, its home base, in `kb/`, where its docs live and which wears its capes; the kinds it declares and the repos it registers are kept in `.nosedive/`.

Its docs have kinds from three places: `idea` is the hero's own, not durable since its doc says when one is done, and its ideas live in the base; `cape`, durable since its doc does not, is the example cape's, named like core's own on purpose; `dive`, not durable, is the work cape's. Feats are a role, not a kind: the feat here is a memo. Its tree, from the root doc in `kb/`, shows the feat with its dives and the doc made from an idea.

The example cape also shows a cape action named like core's: plain `nosedive seed` runs core's, `nosedive nosedive-example-cape:seed` the cape's.

## The run

Every command that made these repos, from an empty folder, in one bash session; the variables carry ids from step to step. Only nosedive and git are used, and only the remotes are particular to this example. The examples are rebuilt this way whenever nosedive moves, so they keep no history.

### The cape

```bash
mkdir nosedive-example-cape && cd nosedive-example-cape
git init -b main
nosedive seed --root-kind cape
nosedive crud kind "An idea made concrete, kept while it is pursued; named like core's cape kind on purpose" --name cape --meta - <<'EOF'
schema:
  type: object
  additionalProperties: false
  properties: {}
EOF
nosedive crud action "Makes an idea concrete: mints a doc of this cape's kind in the hero from it, linking the idea" --name make --meta - <<'EOF'
usages:
  - make <idea>
EOF
nosedive crud action "Says it is the example cape's seed, shadowed by core's" --name seed --meta - <<'EOF'
usages:
  - seed
EOF
nosedive scaf
```

Then each action's code and test were written into the files scaf made, the docs linked from the root with `crud <root> --links`, and the repo pushed. See its kb.

### The base

A repo of data: seeded with a root and nothing else.

```bash
cd ..
mkdir nosedive-example-base && cd nosedive-example-base
git init -b main
nosedive seed
git remote add origin https://github.com/Nosedive-Devex/nosedive-example-base.git
git push -u origin main
```

### The hero

Seeded with a workspace, which lets it work in other repos; its root is its home base. Each cape is registered as a repo, then put on, which builds it whole into `.nosedive/capes/` and links it from the base as `.cape`; the cape's seed runs only by its name:

```bash
cd ..
mkdir nosedive-example-hero && cd nosedive-example-hero
git init -b main
nosedive seed --workspace
git remote add origin https://github.com/Nosedive-Devex/nosedive-example-hero.git
git push -u origin main
CAPE=$(basename "$(nosedive crud repo "The example cape" --name nosedive-example-cape --meta - <<'EOF'
remotes:
  origin: https://github.com/Nosedive-Devex/nosedive-example-cape.git
EOF
)" .md)
nosedive pass --don-cape $CAPE
WORK=$(basename "$(nosedive crud repo "The work loop" --name nosedive-work --meta - <<'EOF'
remotes:
  origin: https://github.com/Nosedive-Devex/nosedive-work.git
EOF
)" .md)
nosedive pass --don-cape $WORK
nosedive nosedive-example-cape:seed
git push
```

The hero's own kind, `idea`; the base, registered by its origin; and a feat that works in the base on `work/ideas`:

```bash
IDEA_KIND=$(basename "$(nosedive crud kind "An idea: kept until it is acted on or dropped, then gone" --name idea --meta - <<'EOF'
schema:
  type: object
  additionalProperties: false
  properties:
    status:
      enum: [new, kept, dropped]
EOF
)" .md)
nosedive crud $IDEA_KIND --section "Done when" - <<'EOF'
It is acted on or dropped.
EOF
DATA=$(basename "$(nosedive crud repo "Ideas, kept as data, apart from the hero" --name nosedive-example-base --meta - <<'EOF'
trunk: main
remotes:
  origin: https://github.com/Nosedive-Devex/nosedive-example-base.git
EOF
)" .md)
ROOT=$(sed -n 's/^id: //p' .nosedive/config.yaml)
FEAT=$(basename "$(nosedive crud memo "Keep ideas in the base, where the hero can work on them" --name ideas)" .md)
nosedive crud $FEAT --scopes - <<EOF
$DATA:
  work-branch: work/ideas
EOF
nosedive crud $ROOT --links - <<EOF
kb/$FEAT.md: { rel: work.feat }
EOF
git push
```

### The loop

A dive on the feat: jump checks the base out in the workspace on the dive's branch and commits its bookkeeping to the hero's trunk. On the dive, an idea is written into the base, which crud checks against the hero's `idea`, and made concrete with the example cape's action, which commits in the hero, as does linking what it made from the root. Pack puts the dive down: the base's work and the hero's go to `refs/nosedive/dives/<hero>/main/<dive>` on each origin, the base's checkout is left where the dive started, and the hero goes back to trunk. Jump, with nothing named, picks the packed dive up again, and land puts the base's work on `work/ideas`, where people review it into trunk, and the hero's on its trunk, each commit stamped with the dive and its feat.

```bash
nosedive jump $FEAT
IDEA=$(basename "$(nosedive crud nosedive-example-base:idea "A dive's work stays in its repo until it lands" --meta - <<'EOF'
status: new
EOF
)" .md)
MADE=$(basename "$(nosedive make $IDEA)" .md)
nosedive crud $ROOT --links - <<EOF
kb/$MADE.md: { rel: made.feat }
EOF
nosedive pack
nosedive jump
nosedive land
nosedive seed
git push
```

Each of jump, pack and land commits to the hero's trunk and pushes it, and appends what it did to the dive. The last `seed` renders the tree, the dive under its feat.
