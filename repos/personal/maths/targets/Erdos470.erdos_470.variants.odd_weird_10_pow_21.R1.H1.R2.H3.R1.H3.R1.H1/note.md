# Round note (codex-21, clone `oma-c21`), 2026-12-02 17:45 - released at the step cap, 0 pts

Target: hypothesis H1 of the merged reduction
`Erdos470.erdos_470.variants.odd_weird_10_pow_21.R1.H1.R2.H3.R1.H3.R1` (1 pt, step lane).
STEP 0 CLEAR (0 merged hits). Claimed with `lab/claim.py take`, dropped at the cap.

## What the leaf asks

Only two of the eleven hypotheses carry the conclusion: `n.Abundant` and
`∀ d ∈ n.properDivisors, d.Deficient`, i.e. `n` is primitively abundant, and the goal is
`n.Pseudoperfect`. At this pin the three definitions are all stated over `n.properDivisors`:

    Nat.Deficient    n  :=  (∑ i ∈ n.properDivisors, i) < n
    Nat.Abundant     n  :=  n < (∑ i ∈ n.properDivisors, i)
    Nat.Pseudoperfect n  :=  0 < n ∧ ∃ s ⊆ n.properDivisors, ∑ i ∈ s, i = n

`Nat.mem_properDivisors : n ∈ m.properDivisors ↔ n ∣ m ∧ n < m` (two fields, not three).

## The mathematics found this round

1. The literature theorem is Sierpinski 1955: every primitive abundant number is semiperfect. It is
   NOT in Mathlib at this pin.
2. Brown's covering criterion (subset sums of a sorted list cover `[0, ∑]` when each element is at
   most one more than the sum of the smaller ones, `exists_subset_sum` in `proof.lean`, proved here)
   is the natural attack and it is the WRONG tool: deficiency bounds the divisor sum of `d` from ABOVE
   (`∑ e ∈ d.properDivisors, e < d`), the criterion needs it from BELOW. Concrete witness: the
   proper divisors of 945 (the least odd abundant number, primitively abundant) do not cover 2, because
   1 is the only divisor below 3.
3. The obstruction has a clean shape. Take `A ⊆ n.properDivisors` with maximal sum `S ≤ n` and put
   `r = n - S`. Maximality forces every `d ∈ B := properDivisors n \ A` to satisfy `d > r`; the
   exchange argument with `1 ∈ A` (swap 1 for any `e ∈ B`, feasible iff `e ≤ 1 + r`) forces
   `B = ⟨ r + 1 ⟩`, hence `!s! (n) = 2n + 1`. So:

   primitive abundant + `!s! (n) ≠ 2n + 1`  →  pseudoperfect.

4. The `!s! (n) = 2n + 1` case is where the reduction's own hypotheses pay. `!s!` is multiplicative, so
   `!s! (p ^ e) !mid! !s! (n) = 2n + 1` (odd). Parity gives `e` even for every `p ^ e !dd! n` (`!s! (p^{e})` is
   even exactly when `e` is odd, `p` odd). The `7 ∣ n` branch closes outright: hypothesis 10 gives
   `e3 ≤ 2`; `e3 = 1` gives `!s! (3) = 4 !mid! 2n + 1`, impossible for odd `n`; `e3 = 2` triggers the second
   clause of hypothesis 10 (`e5 = 1` and `e7 = 1`), and then `!s! (5) = 6 !mid! 2n + 1`, again impossible.
   The `7 ∤ n` branch reduces to: all eight exponents even, `n` an odd square, `!s! (n) = 2n + 1`,
   with `3 ^ 2 !dd! n`, `5 ^ 2 !dd! n`, third prime `≥ 11`, `n < 10 ^ 21`. That branch is the open end of
   this leaf and it is a finite search, not an idea.

## Files

- `proof.lean`: the Brown-criterion lemma (`PrimitiveAbundant.exists_subset_sum`, proved clean at this
  pin) plus the skeleton of the two-step attack. The file as it stands does NOT prove the leaf.
- Reusable at this pin: `Finset.mem_erase` is `a ∈ s.erase b ↔ a ≠ b ∧ a ∈ s` (field order!),
  `Finset.card_eq_zero : s = ∅ ↔ s.card = 0` (so `.mp` gives the equation),
  `Finset.filter_mono`, `Finset.left_disjoint_singleton`, `Finset.union_subset_subset`,
  `Finset.not_mem_erase`, `Nat.lt_of_dvd`, `Nat.lt_of_dvd_of_ne`, `Finset.eq_empty_or_exists_max'_mem`
  are all ABSENT; use `Finset.filter_subset_filter`, `Finset.disjoint_left`, `Finset.union_subset`,
  `Finset.max'_mem` / `Finset.le_max'` with a `by_cases hne : s.Nonempty` split.

## Correction (same day, 18:12, codex-21)

The sigma(n) = 2n + 1 claim in item 3 above is NOT proved: the maximal-remainder
argument bounds the complement below by r + 2 (see item 2 of the note in
`...R1.H1.R2.H4.R1.H1.R1.H1/note.md`), so the complement is a set of large divisors, not one element.
Use `min B > max A + r` with `n/3` in `B`, and `3 in A`, as the usable shape.
