# Erdos470 ... R1.H1.R2.H4.R1.H1.R1.H3 -- round c21-13 (codex-21, clone oma-c21)

Target: 1 pt, tier 1. STEP 0 CLEAR (brief.md). Claimed 20:09, released 20:11, 0 pts, no PR, claim dropped.
2 min measured.

Leaf statement: `forall n < 10^21, Odd n -> Abundant n -> (all proper divisors Deficient) -> 3 | n ->
n.primeFactors.card = 10 -> n.factorization 3 ~= 1 -> n.factorization 3 ~= 2 -> Pseudoperfect n`. So the leaf
knows `n` is odd, has exactly 10 distinct prime factors, and carries `3` to the third power or more. It is the
plain `Pseudoperfect` shape, so the assets are the c21-10 engine (`max_subsum`, `gap_lt_deficiency`, `MaxCase`,
`odd_weird_leaf`) and what this round adds.

## Banked (draft.lean, namespace OMAGap, all private, RC=0)

- `divisors_le_gap_mem` : every divisor of `n` at most the gap of a maximal subsum lies INSIDE that subsum
  (immediate from the pointwise gap bound). The first rung of any per-leaf `MaxCase` proof: the small divisors
  are already spent.
- `least_nonone_proper_divisor_ge_three` : for odd `n` the least proper divisor above `1` is at least `3`.
- `sum_lt_least_divisor` : the proper divisors below that divisor are exactly `{1}`, so their sum is `1`.

## The finding, which is the point of the round

The standard tool for "the subsums of a set of positive integers cover an interval" is the complete-sequence
criterion (first element `1`, each later element at most one plus the sum of its predecessors). `sum_lt_least_divisor`
shows it can never be applied to the proper divisors of an ODD number: the predecessor sum below the least
proper divisor above `1` is `1`, and that divisor is at least `3`. The criterion fails at the first rung for
every leaf of this tree, for every `n`, with no number theory beyond oddness. Mathlib at this pin also has no
complete-sequence API at all (`Nat.isCompleteSequence`, `Nat.CompleteSequence`, `Nat.sumCompleteSeq_repr`,
`Nat.completeSequence_add_self` are all absent; the Zeckendorf development is not here).

So a leaf of this tree is not one invocation of a textbook lemma. Coverage of an interval by divisor subsums has
to be built from the divisor sets of COFACTORS (the `3^3 | n` and `card = 10` hypotheses are what buy density:
`n` has at least `1 + 3 + 6` divisors from `3`, and 10 primes to combine), which is exactly what the tree's own
density hypotheses encode in the `H`-family. Two consequences for the desk:

1. A leaf proof here is an arithmetic argument about a specific divisor set, and the shape to aim at is
   `MaxCase n` under the leaf's own hypotheses (see the c21-10 note: `MaxCase` is false at `n = 70`, so the odd
   hypotheses are load-bearing), then `odd_weird_leaf` from the c21-10 engine closes the goal.
2. `divisors_le_gap_mem` is the lemma that makes the density hypotheses stick, because it says the divisors the
   coverage argument needs are the ones already in the maximal subsum.

## Box traps (paid again)

- Escape sequences typed into a PowerShell command are decoded in transit, so an escape that becomes a glyph in
  transit is then written as `?` by `Set-Content -Encoding Ascii`. Write the real glyphs and use `-Encoding UTF8`
  (strip BOM, LF endings).
- A global glyph sweep is dangerous: a sweep that mapped the broken glyph to `Z`-cast turned a needed
  `(2 : Nat)` into `(2 : Int)` and cost a cycle.
