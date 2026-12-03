# oeis-a254041.R1.H1 - filed, 23 pts (PR 181752, blob a6923230)

`H1` is the finite range of the A254041 conjecture (the sexy-prime Goldbach, credit @dogaozden for the
reduction, @eltociear for the statement): for every `n` with `4 < n <= 300`, `2n` is a sum of two terms of
A136207, the primes `p` with `p - 6` or `p + 6` prime.

## Why it is true

For each of the 296 values `n = 5..300` a witness pair `(p, q)` was computed in Python (both members in
A136207, `p + q = 2n`). The table is `tmp/c23_witness_bal.json`; the generator is `tmp/c23_gen_h1c.py`.
`H2` (`n > 300`) is the open part and is untouched.

## Proof shape (and the three costs that shaped it)

`proofs/oeis-a254041.R1.H1.lean`: `interval_cases n` on the two bounds, then one
`exact ⟨p, q, sex ⟨by decide, by decide⟩, sex ⟨by decide, by decide⟩, rfl⟩` per case, where
`sex {p} (h : p.Prime ∧ ((p - 6).Prime ∨ (p + 6).Prime)) : IsA136207 p := h`.

1. A single decidable search over the whole table (`∃ x ∈ pairs, ...` with a 296-row literal) is true,
   and `norm_num` proves it per case in the merged `oeis-a303702.R1.H1` shape, but here the `Decidable`
   instance for a 296-element bounded existential dies at `maximum recursion depth`. Per-case witnesses keep
   every kernel check scalar.
2. `IsA136207` is a plain `def`, so instance search will not unfold it: `decide` fails to synthesize
   `Decidable (IsA136207 p)`. The membership predicate has to be written out, and `sex` converts it back
   (defeq, no kernel cost).
3. `Nat.Prime` on literals past ~220 needs `set_option maxRecDepth 100000 in`; the default 512 is a
   recursion in the primality procedure, not in the proof. Pair choice matters: witnesses are balanced
   (`min q`) so the largest prime tested is 373, not 593.

`set_option maxHeartbeats 0 in` is what the merged finite-range proofs use; the run is heartbeat-cheap
because every check is on a literal.

## Rig

`bin/rawcheck.sh <id> <name> <inbox-file>` on `OMA_ROOT=~/oma-c23` is the loop: the kernel compile and the
axiom audit with lint's filing gates skipped, 2-4 minutes a cycle, on the lane's own lock. `lab/probe.py`
only reaches the formal-conjectures tree, so a file that imports `OMAReductions.*` has to go through
rawcheck instead. Verdict then came from `lab/check.py` on the same root: `accepted`, axioms
`propext, Classical.choice, Quot.sound`.
