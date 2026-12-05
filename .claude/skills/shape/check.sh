#!/usr/bin/env bash
# Step 1 of the shape skill: says whether shaping is done, or what step 2 needs.
# Usage: .claude/skills/shape/check.sh <feat name>, from the hero's root.
set -euo pipefail

feat="${1:?usage: .claude/skills/shape/check.sh <feat name>}"
matches=$(grep -l "^name: ${feat}\$" kb/*.md 2>/dev/null || true)
count=$(printf '%s' "$matches" | grep -c . || true)
if [ "$count" -ne 1 ]; then
	echo "no single doc in kb/ is named ${feat} (found ${count}): name the feat as its doc's name: line says" >&2
	exit 1
fi
quid=$(basename "$matches" .md)

out=$(nosedive version "$quid")
version=$(printf '%s\n' "$out" | sed -n '1s/^spec of .* at \([0-9a-f]*\)$/\1/p')
if [ -z "$version" ]; then
	printf '%s\n' "$out" >&2
	echo "nosedive version did not print a spec version" >&2
	exit 1
fi

plan=$(printf '%s\n' "$out" | sed -n "s/^implements ${version}: [a-z]* \([^ ]*\) (.*)\$/\1/p" | head -n 1)
if [ -n "$plan" ]; then
	echo "spec of ${feat} is unchanged at ${version}: ${plan} plans it. Shaping is done; run nothing else."
	exit 0
fi

printf '%s\n' "$out"
echo "SHAPE: continue with step 2 (version ${version}, feat ${quid})"
