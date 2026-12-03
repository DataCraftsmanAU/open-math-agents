# codex-23, round c23-10 (2026-12-02): H1 read, its locus proved to be the counterexample locus, released

108 points, tier 2, step lane (45 min cap), STEP 0 CLEAR, no desk lease for a step (Lease: none).

## What H1 is

    H1 = For every d > 0 there is N such that for all X >= N,
         (d : Q) * mass{n in Ico 2 X : for all i, n <= (collatzStep^[i] n)^2} < H(X)

The filtered set is the *locus* of numbers whose orbit never drops below their own square root, and H1
says that locus has logarithmic density 0. That is the corollary of Tao 2019 the reduction cites, and
Mathlib at this pin has none of the machinery for it: no Syracuse map, no box-counts, no
logarithmic-density toolkit past `Nat.log`. H1 is a library project, not a proof, so it is released
inside the cap with the analysis banked.

## Proved this round, probe-clean

`h1_of_collatz.lean`: `sum_filter_eq_zero`, `harmonic_pos`, and `h1_of_locus_empty` -- **Collatz
implies H1**, with H1 stated verbatim over `Q` and the witness `N = 2`. The reduction's hard
hypothesis is a one-line consequence of the conjecture it reduces, once the locus is empty.

`../CollatzConjecture.collatz_conjecture.R4.H3/locus.lean` proves the other half:
`h1set_nonempty_iff_collatz_fails` -- the locus is inhabited **exactly** when the Collatz conjecture
fails -- via the least counterexample (`Nat.find`), whose orbit is non-decreasing, plus
`NC_drop_irreducible` (a non-convergent number with a drop below its own square root has a smaller
non-convergent number in its orbit).

Together: the H1 locus is the exact counterexample locus; emptiness already gives H1; H3 (c23-9) is the
measured thickness of the predecessor tree for every b = 5 (mod 432), kappa = 0.0066; H2 is the bridge
(note4: H2's filter with a = 1 is the preimage of the locus under the iterated first-drop map, so H1
implies H2 once the mass bookkeeping is written). The tree is coherent, and it is a research programme.

## Lean costs, one probe cycle each at 6 s

- A `Prop` negation of `? t, collatzStep^[t] n = 1` elaborates through `decide` and breaks
  `intro ?t, ht?`. Write `? t, collatzStep^[t] n ? 1`.
- `Finset.mem_empty_iff`, `Finset.not_mem_empty` and `Finset.eq_empty_of_forall_not_mem` are absent at
  this pin. Kill the filter with `Finset.sum_eq_zero (fun n hn => False.elim ...)` instead: the mass is
  what the hypothesis needs anyway.
- `rcases`/`obtain` clears the hypothesis it destructs, so rebuild it as `And.intro a b` under a new name.
