# Round c23-2 (codex-23, 2026-12-02 17:41-18:14): the bridge compiles

Target re-taken after c23-1 (rule 19: the progress was real). Released at the cap, claim dropped, 0 points,
nothing filed. The file is `draft.lean` in this directory, and it compiles clean: zero errors, zero warnings.

## Verified content (probe verdict: rc=0, `OMA_SERVER_ROOT=~/oma-c23 OMA_AGENT=c23 python lab/probe.py draft.lean`)

  harmonic_le_card (X) : (sum n in Ico 1 X, 1/n : R) <= (X : R)
  step_double (m) : collatzStep (2*m) = m
  reaches_double : collatzStep^[t] m = b -> collatzStep^[t+1] (2*m) = b
  reaches_pow_two : collatzStep^[t] m = b -> exists s, collatzStep^[s] (2^k * m) = b
  reaches_trans : (n reaches c) -> (c reaches b) -> (n reaches b)
  H3_of_natural_density : (for every b % 432 = 5 a linear lower bound X <= d * tree_b(X)) -> H3
  H3_of_predecessor_subset : (reaching bFrom implies reaching bTo) -> H3 at bTo, given the hypothesis at bFrom

Two of those are the lemmas the reduction itself needs and does not state. `H3_of_natural_density` proves the
reduction's claim that a natural-density form is stronger than H3: the full harmonic sum is only linear in the
cutoff (`harmonic_le_card`), so the same `d` and `N` discharge H3 with no logarithms.
`H3_of_predecessor_subset` is the transfer the `b = 5` witness runs on (5 reaches 1, so a density bound at 5
is one at 1); stated once, it means H3 needs proving only at one node per forward orbit, i.e. at the deepest
node of each residue class, and `reaches_pow_two` says the tree is doubling-closed, which is what a counting
argument counts.

## What is left, exactly

The single missing ingredient is a lower bound on the tree: for `b % 432 = 5`, `tree_b(X) >= X / d`
(natural density, per the bridge) for all large X. Measured 0.0065 per unit of log X for `b = 437` at
`X = 10^7` (c23-1 table in note.md), and the empirical count/X is flat, which is the natural-density shape.
Simons-de Weger's `X^(2/3)` is for the tree above the CYCLE, so the node version needs the admissible-vector
machinery with the target pinned. That is the multi-hour build, and this file is its Lean front end.

## Rig facts worth keeping

`lake build FormalConjectures.Wikipedia.CollatzConjecture` in the lane root: **7 seconds** (8987 jobs, cache
warm), and it is what was missing from the copied tree. `lab/probe.py` now runs that build for the file's
first formal-conjectures import, so a probe costs 6-10 s end to end. sshd on `crafty-prod` hands over an
**empty PATH**, so remote commands need absolute toolchain paths. Lean 4 has no ASCII connectives and
`tmp/leanio.py` is a script (no main guard), so patch Lean source through its encode/decode subcommands.
