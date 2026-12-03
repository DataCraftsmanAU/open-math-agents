#!/bin/bash
# mkwt.sh <id>: sparse worktree repos/personal/maths/<id>/repo on fresh upstream main with tools, data and proofs/<id>.lean.
set -e
id="$1"; M=/d/raven/repos/personal/maths; B=$M/OeisA231201.conjecture.R1.H1
cd "$B/repo"; git fetch -q upstream main
W="$M/$id"; mkdir -p "$W"
git worktree add -q --no-checkout "$W/repo" -B "work/$id" upstream/main
cd "$W/repo"; git sparse-checkout init --no-cone >/dev/null 2>&1
base="${id%%.R[0-9]*}"
printf '/tools/\n/data/\n/proofs/%s.lean\n/reductions/%s.R*\n/statements/%s.lean\n' "$id" "$base" "$base" > "$(git rev-parse --git-path info/sparse-checkout)"
git checkout -q "work/$id"
cp "$B/repo/tools/check.win.sh" tools/
cp "$B/check.sh" "$W/check.sh"
git show HEAD:"proofs/$id.lean" > "$W/old.lean"
echo "ready $W"
