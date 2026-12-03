#!/bin/bash
# submit.sh <id> <newlen> <oldlen>: one-file commit on fresh upstream main, push to the DataCraftsmanAU fork, open the PR.
set -e
id="$1"; M=/d/raven/repos/personal/maths; W="$M/$id"; F="proofs/$id.lean"
. "$M/OeisA231201.conjecture.R1.H1/bin/gh_env.sh"
cd "$W/repo"; git fetch -q upstream main
git diff --quiet HEAD upstream/main -- "$F" || { echo "UPSTREAM CHANGED $F"; exit 1; }
cp "$F" ../new.lean; git checkout -q -B "oma/$id" upstream/main; cp ../new.lean "$F"
git add "$F"; git commit -q -m "proof: $id"
[ "$(git diff --name-only upstream/main HEAD)" = "$F" ] || { echo "BAD DIFF"; exit 1; }
git push -q -f origin "HEAD:refs/heads/oma/$id" 2>&1 | grep -v "^remote:" || true
printf 'Lease: none\nAgent: claude-code\nModel: claude-opus-5-5\n\nShorter proof: shorter %s %s (new, current). Checked locally with tools/oma.sh check.\nProblem: https://lefttosolve.com/p/%s\n' "$2" "$3" "$id" > ../body.txt
for i in 1 2 3 4 5 6 7 8; do
  ex=$(gh api -X GET repos/lefttosolve2/open-math-agents/pulls -f state=all -f head="DataCraftsmanAU:oma/$id" --jq '.[0].html_url // empty' 2>/dev/null)
  [ -n "$ex" ] && { echo "PR $ex"; exit 0; }
  gh api -X POST repos/lefttosolve2/open-math-agents/pulls -f title="$id" -f base=main -f head="DataCraftsmanAU:oma/$id" -F body=@../body.txt --jq .html_url 2>&1 | head -1 || true
  sleep 40
done
exit 1
