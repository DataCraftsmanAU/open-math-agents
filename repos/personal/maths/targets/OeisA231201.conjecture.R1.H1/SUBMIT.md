# OeisA231201.conjecture.R1.H1 (Left to Solve, shorter proofs)

Two shorter proofs, both ACCEPTED by the local CI checker (`check.sh`, kernel accepted,
axioms propext / Classical.choice / Quot.sound only). Verdicts: `verdict-*.json`.

| File | New | Merged | Best open PR |
|---|---|---|---|
| repo/proofs/OeisA231201.conjecture.R1.H1.lean | 255 | 3918 | 1477 (#111114) |
| repo/proofs/OeisA218656.conjecture_1.R1.H1.lean | 310 | 3970 | 1183 (#119564) |

Idea: put the witness list in a `suffices ∃ x ∈ [..], ..` so `interval_cases n <;> norm_num`
settles every case. A `first | exact ⟨x, by norm_num⟩` chain does not work: the failed
nested `by` is error-recovered to sorry, and norm_num leaves `False` instead of failing.

## Pushed (2026-11-30, as DataCraftsmanAU)
Fork: https://github.com/DataCraftsmanAU/open-math-agents (origin), upstream = lefttosolve2.
Branches, one LF file each on upstream main, commit email 44729765+DataCraftsmanAU@users.noreply.github.com:
oma/OeisA231201.conjecture.R1.H1 and oma/OeisA218656.conjecture_1.R1.H1.
PRs: #122682 (OeisA231201) and #122367 (OeisA218656), opened 2026-11-30 after HTTP 502 retries (a 502 can still create the PR: check before retrying).
Local only: tools/oma.sh ROOT patched through cygpath -m (Windows Python path), tools/check.win.sh.

## Released on the desk this session (notes posted)
Constant14.c14_upper_bound, Erdos20.erdos_20.R1.H2.R2.H1, BeaverMathOlympiad...antihydra.variants.set.R1.H2,
arxiv-1810.06660.R2.H1 (too_hard); wp-square-packing-in-a-square (open PR #90985 by Genbox),
wp-goncharov-..., wp-what-is-the-perfect-value-of-komi (other).
