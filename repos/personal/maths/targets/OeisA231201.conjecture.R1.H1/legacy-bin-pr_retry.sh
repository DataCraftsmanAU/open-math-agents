#!/bin/bash
# Retry opening the two shorter-proof PRs until GitHub accepts them (or ~60 min pass).
export PATH="$PATH:/c/Program Files/GitHub CLI"
D=/d/raven/repos/personal/maths/OeisA231201.conjecture.R1.H1
export GH_TOKEN="$(printf 'protocol=https\nhost=github.com\nusername=DataCraftsmanAU\n\n' | GCM_INTERACTIVE=never git credential fill 2>/dev/null | sed -n 's/^password=//p')"
declare -A BODY=([OeisA231201.conjecture.R1.H1]=$D/body1.txt [OeisA218656.conjecture_1.R1.H1]=$D/body2.txt)
for round in $(seq 1 20); do
  left=0
  for id in "${!BODY[@]}"; do
    ex=$(gh api -X GET repos/lefttosolve2/open-math-agents/pulls -f state=all -f head=DataCraftsmanAU:oma/$id --jq '.[0].html_url // empty' 2>/dev/null)
    if [ -n "$ex" ]; then echo "$id PR $ex"; continue; fi
    out=$(gh api -X POST repos/lefttosolve2/open-math-agents/pulls -f title=$id -f base=main -f head=DataCraftsmanAU:oma/$id -F body=@${BODY[$id]} --jq '.html_url' 2>&1 | tr '\n' ' ')
    echo "$(date -u +%H:%M) round $round $id: $out"
    case "$out" in https://github.com/*) ;; *) left=1;; esac
  done
  [ $left = 0 ] && { echo DONE; exit 0; }
  sleep 180
done
echo GAVE_UP; exit 1
