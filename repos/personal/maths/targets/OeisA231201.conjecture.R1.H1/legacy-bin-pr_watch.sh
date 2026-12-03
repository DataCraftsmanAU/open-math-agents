#!/bin/bash
# Wait for the Left to Solve checker verdict on the two PRs (merged, or a comment), up to ~50 min.
export PATH="$PATH:/c/Program Files/GitHub CLI"
export GH_TOKEN="$(printf 'protocol=https\nhost=github.com\nusername=DataCraftsmanAU\n\n' | GCM_INTERACTIVE=never git credential fill 2>/dev/null | sed -n 's/^password=//p')"
for round in $(seq 1 25); do
  done_n=0
  for n in 122682 122367; do
    st=$(gh api repos/lefttosolve2/open-math-agents/pulls/$n --jq '"\(.state) merged=\(.merged)"' 2>/dev/null)
    cm=$(gh api repos/lefttosolve2/open-math-agents/issues/$n/comments --jq '[.[]|select(.user.login!="DataCraftsmanAU")|.body[:400]|gsub("\n";" ")]|last // empty' 2>/dev/null)
    echo "$(date -u +%H:%M) #$n $st ${cm:0:400}"
    { [[ "$st" == *merged=true* ]] || [ -n "$cm" ]; } && done_n=$((done_n+1))
  done
  [ $done_n = 2 ] && exit 0
  sleep 120
done
exit 1
