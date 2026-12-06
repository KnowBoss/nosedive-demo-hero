# [nosedive-demo-hero](kb/01a2439b-e6b8-7766-abfa-1f3c22bc2708.md)

The hero the [nosedive](https://nosedive.dev) demo runs from. An agent shapes and builds one feat, [health-page](kb/01a2439c-eaae-72c9-914e-baad573bd5cc.md), across two app repos, [nosedive-demo-backend](https://github.com/KnowBoss/nosedive-demo-backend) and [nosedive-demo-frontend](https://github.com/KnowBoss/nosedive-demo-frontend), with two skills:

- [shape](.claude/skills/shape/SKILL.md): versions the feat's `## Spec` with `nosedive version`, reads the apps' code on a read-only dive, and mints a goal for that spec version when the code falls short. Shaping again with the spec unchanged finds that goal and does nothing.
- [build](.claude/skills/build/SKILL.md): jumps each goal under the feat, builds it in the apps, and lands it on the goal's work branches.

It wears two capes: [nosedive-work](https://github.com/KnowBoss/nosedive-work) for the dive loop, and [nosedive-spec](https://github.com/KnowBoss/nosedive-spec) for `version`. Its own kind, [goal](.nosedive/kinds/01a2439c-bc66-78ef-8fd6-c14f0021b6d3.md), names the spec version it builds in `meta.spec`.

The demo clones this repo and both apps at a fixed commit into local remotes, so its pushes never reach GitHub, and main stays where the demo starts.
