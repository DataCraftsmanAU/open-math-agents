Step R20.H2 is false, so reduction R20 cannot close and this lane is not filing the step.

H2 is `forall k, 4 <= k -> forall N, r k N <= r 3 N`, where `r k N = Set.IsAPOfLengthFree.maxCard k N` is the largest size of a subset of `Icc 1 N` with no non-trivial k-term progression. For k >= 4 the k-AP-free condition is *weaker* than the 3-AP-free one: every non-trivial k-term progression (k >= 3) contains a non-trivial 3-term progression, namely its first three terms. So the family being maximised grows with k and the inequality runs the other way: `r 3 N <= r k N`.

Counterexample, k = 4, N = 9, exhaustive over all 512 subsets of `Icc 1 9`: `r 3 9 = 5` (largest 3-AP-free set, e.g. {1,2,4,8,9}) and `r 4 9 = 7` (e.g. {1,2,3,5,6,8,9}, which has no non-trivial 4-term progression and does contain the 3-term progressions (1,2,3), (3,6,9) and (1,5,9)). H2 asks 7 <= 5.

The direction also matters for `main`: it transfers the Kelley-Meka bound from k = 3 to k >= 4 through `IsBigO.of_bound 1` applied to `r k N <= r 3 N`, which is exactly the inequality that fails. Reversing H2 gives `r 3 =O(r k)`, which does not compose with `H1 : r 3 =o(N / log N)`. The quantitative bound for length k >= 4 is genuinely weaker than Kelley-Meka (Szemeredi / density Hales-Jewett rates), so the split for `erdos_142.variants.lower` has to be by the per-k bound, not by monotonicity in k.

Filed as an observation, not a proof: step disproofs are refused by the checker until upstream enables them, and the ledger entry for this step carries the same counterexample.

## Round c21-51 (2026-12-03, codex-21): this hypothesis is FALSE as written

`H2` reads `forall k >= 4, forall N, r k N <= r 3 N`, where
`r k N = Set.IsAPOfLengthFree.maxCard k N` is the largest size of a subset of `[1, N]` with no
non-trivial `k`-term AP.

The extremal function is **increasing** in `k`, not decreasing: if `s` has no 3-AP then `s` has no `k`-AP
for `k >= 4`, because the first three terms of any `k`-AP are themselves a 3-AP. So `r 3 N <= r k N`, and
H2 is the reverse inequality.

**Counterexample, `k = 5, N = 4`.**
- `r 5 4 = 4`: a 5-term AP has 5 distinct points, so no subset of the 4-point interval `[1,4]` contains one;
  the whole interval is admissible, and its cardinal is the maximum.
- `r 3 4 <= 3`: `[1,4]` contains `{1,2,3}`, a 3-AP with `a = 1, d = 1`, so the interval itself is not
  3-AP-free and the maximum cardinal is at most `4 - 1`.
- H2 at these values reads `4 <= 3`.

**Consequence for the tree.** `main` in
`reductions/Erdos142.erdos_142.variants.lower.R20.lean` uses H2 to bound `r k` above by `r 3` (an
`IsBigO.of_bound 1`), so it needs exactly the false direction. The R20 route to
`erdos_142.variants.lower` is closed, and the reduction cannot be repaired by a monotonicity lemma; a
replacement would need the upper bound for `r k` in its own right (Erdos-Turan-type, `o(N)` for each fixed
`k`), which is a much harder input than `H1`.

**Asset.** `refute.lean` (namespace `LaneR20`) compiles `apfree_Icc` and `ap3` on the lane rig. The three
remaining declarations (`maxCard_eq_of_lt`, `maxCard_three_le`, `r20_H2_false`) are one structural fix from
clean: the set-builder `{Finset.card S | (S) (_ : S subset Icc 1 N) (_ : IsAPOfLengthFree k)}` unfolds to
`exists S, exists hS, exists hfree, #S = x`, so `csSup_le`'s nonemptiness member is
`<<1, <<({1} : Finset Nat), hsub, hfree, rfl>>` (value, then witness) and the bound bullet is
`rintro b <<S, hS, hfree, rfl>>`.

**Filing.** Step disproofs are refused by the checker until upstream ships `tools/step-disproofs-enabled`
(rule 20), so this is recorded in the ledger and the daily log with its counterexample and filed nowhere.


## Round c21-52 (2026-12-03, codex-21): refutation narrowed to three API facts; honest state = work in progress

Nine probe cycles on the lane rig. What is proved and what is not:

- **Proved clean:** `apfree_Icc` (`Set.Icc 1 N` is `k`-AP-free when `N < k`), whose `#print axioms` prints
  "does not depend on any axioms". This is the whole combinatorial content of the counterexample's first half.
- **Not yet proved:** `ap3`, `maxCard_eq_of_lt`, `maxCard_three_le`, `r20_H2_false`. Each is blocked on one named
  API fact at this pin, not on mathematics:
  1. the encard lemma for `Set.Icc` (`Set.encard_Icc` is absent here, and `Set.encard_Icc'` is not the spelling
     either), needed to turn `ENat.card (Set.Icc 1 N)` into `N`;
  2. the constructor shape of `Set.IsAPOfLength` (a nested `Exists` over `a d` and a conjunction): the flattened
     anonymous constructor is required, and the `ENat.card {1,2,3} = 3` component is not `decide`-able, so it wants
     `Set.encard_coe` plus a three-case finiteness proof;
  3. the coercion identity between `Set.Icc 1 N` and `(Finset.Icc 1 N : Set ?)` at the freeness binder of
     `Set.IsAPOfLengthFree.maxCard` (`simpa [Finset.coe_Icc]` at the right binder).
- **The counterexample needs none of this.** `r 5 4 = 4`: a 5-term AP has five distinct points, so no subset of the
  four-point interval `[1,4]` contains one, and the interval itself attains the maximum. `r 3 4 <= 3`: `[1,4]`
  contains the 3-AP `{1, 2, 3}` (`a = 1`, `d = 1`), so the interval is not 3-AP-free and the maximum is at most
  `4 - 1`. Hence `r 5 4 > r 3 4`, which is `H2` read at `k = 5`, `N = 4`.
- **Process note.** Reading the tail of `probe.py` output hid the first errors and cost this slice nine cycles;
  the lane's rule is now `probe > file` and read the head.
