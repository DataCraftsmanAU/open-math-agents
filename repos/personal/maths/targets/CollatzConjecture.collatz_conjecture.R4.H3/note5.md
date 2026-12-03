# Round c23-10 close: the locus theorem, proved (locus.lean, probe-clean on ~/oma-c23)

    theorem h1set_nonempty_iff_collatz_fails : (? n, H1set n) <-> (? n, NC n)

with `NC n := 0 < n ? ? t, collatzStep^[t] n ? 1` and `H1set n := 2 ? n ? ? i, n ? (collatzStep^[i] n)?`
(the H1 set of the merged reduction R4, verbatim). Supporting lemmas in the same file, all proved:
`step_pos`, `iterate_pos`, `NC_forward` (non-convergence moves forward along an orbit),
`exists_least_NC` (classical `Nat.find`: the least non-convergent positive integer), and
`NC_drop_irreducible` (a non-convergent number with a drop below its own square root has a smaller
non-convergent number in its orbit).

What it buys the tree:

- The H1 locus is **exactly** the counterexample locus, so H1 (its logarithmic density is 0) is implied
  by the Collatz conjecture and is the weakest possible statement of "the locus is thin".
- The mpr direction is the lemma note4 called "Lemma A": the least counterexample has a non-decreasing
  orbit, so it lies in the locus. It is proved, in 12 lines, `Nat.find` plus `Nat.le_self_pow`.
- `NC_drop_irreducible` is the formal shape of the descent that H2's filter (a = 1) lives on. The mass
  bookkeeping from note4 (preimage of the locus under the iterated first-drop map, doubling chains) is
  the remaining step to H1 implies H2.

## Lean costs from this file, each one a probe cycle

- `def NC (n : ?) : Prop := ... ? ? t, collatzStep^[t] n = 1` elaborates the negation as
  `(decide (? t, ...)) = true`, and then `intro ?t, ht?` fails with "no additional binders". Write the
  negation as `? t, collatzStep^[t] n ? 1` and it behaves.
- `Set` comprehensions over such a predicate do the same; state the locus as a `Prop`-valued `def` and
  use `? n, P n`, not `Set.Nonempty`.
- `rcases`/`obtain` **clears** the hypothesis it destructs, so `obtain ?a, b? := h` makes `h` unknown
  afterwards. Rebuild it (`And.intro a b`) under a fresh name.
- `Nat.find_min h (hlt) (hp)`: the bound comes before the predicate proof, not after.
- Nested anonymous constructors in `exact ?n, ?by omega, h??` parse; a `fun i => ?_` inside `? ?` in a
  `refine` chain is where the parser starts demanding `?`. `And.intro x (fun i => ...)` avoids the fight.
