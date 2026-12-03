#!/bin/bash
# checkbg.sh <id>...: run the local checker for each problem folder in turn and print one verdict line each.
M=/d/raven/repos/personal/maths
for id in "$@"; do
  cd "$M/$id" || continue
  start=$(date +%s)
  bash check.sh "proofs/$id.lean" > verdict.json 2>/dev/null
  python3 -I -c "import json,sys;d=json.load(open('verdict.json',encoding='utf8'));print(sys.argv[1],d['verdict'],d['reason'],'(%ss)'%sys.argv[2]);print('   ',d['log'][:600].replace(chr(10),' ')) if d['verdict']!='accepted' else None" "$id" "$(( $(date +%s) - start ))"
done
