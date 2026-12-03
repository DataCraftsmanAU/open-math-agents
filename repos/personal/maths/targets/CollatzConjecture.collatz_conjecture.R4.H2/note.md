# CollatzConjecture.collatz_conjecture.R4.H2 - 108 pts, tier 2, step lane

Claimed 21:54, released 22:2x (see ledger for the measured figure). **Banked, not filable.**

## The target

`CollatzConjecture.collatz_conjecture.R4.H2` is hypothesis H2 of the merged reduction
`CollatzConjecture.collatz_conjecture.R4`. The step asks for H2 outright, with no hypothesis. H2, as the
merged reduction states it (rationals, harmonic weights):

```
| d Y, 0 < d -> | X a, Y <= X /\ 0 < a /\
  (d : Rat) * (sum n in (Ico 1 X).filter (fun n => (| i, (collatzStep^[i] n)^2 < n) /\ ~(| t, collatzStep^[t] n = a))), 1/n
  < sum n in Ico 1 X, 1/n
```

## What compiles (probe-clean on `~/oma-c23`, `h2_bridge.lean`)

- `filter_a1_subset (X)` - H2's filter at the attractor `a = 1` is a subset of the non-convergent
  integers. The drop-below-sqrt condition is unused.
- `h2_of_collatz (h : converges) : H2` - Collatz implies H2. Witness `a = 1`, `X = max Y 2`; the filter is
  empty, so the mass term is `0`, and the harmonic sum is at least `1` because `1 in Ico 1 (max Y 2)`.
- `h2_of_nonconvergent_sparse` - H2 follows from the single density statement

```
| d Y, 0 < d -> | X, Y <= X /\ (d : Rat) * (sum n in (Ico 1 X).filter (fun n => ~(| t, collatzStep^[t] n = 1)), 1/n)
  < sum n in Ico 1 X, 1/n
```

  via `Finset.sum_le_sum_of_subset_of_nonneg` on `filter_a1_subset` and
  `mul_le_mul_of_nonneg_left ... |>.trans_lt`.

## The reading

H2 at `a = 1` **is** the Tao 2019 corollary (the orbit of almost every integer falls below any prescribed
unbounded function, applied to the constant `2`) restated as a finite harmonic-mass inequality. So H2 is no
stronger than that corollary, and the reduction docstring overstates it as open. `h2_of_nonconvergent_sparse`
is the exact bridge. The only missing ingredient is the density statement itself, and Mathlib at this pin has
no Syracuse map, no logarithmic density and no box-counts, so this is a library project, not a tactic run.

What the bridge does not give for free: an explicit witness. `X` must be produced from an arbitrary scale `Y`,
which is where Tao's quantitative form (log-density zero, i.e. the inequality for every `d`) is really used.

## Dead ends in this tree

- `H3_of_natural_density` (parked in `targets/...R4.H3/`): **false**. Its hypothesis is `X <= d * mass`, and
  `mass <= harmonic <= 1 + log X`, so no `d` satisfies it for large `X`.
- `h2_of_collatz` is an implication, so it cannot be filed as the step: the step has no hypothesis, and rule 8
  forbids adding one. A step disproof is not available (`tools/step-disproofs-enabled` absent).

## Lean notes (Lean 4 pin of the desk, cost a cycle each)

- `(f n) ^ 2` is fine; a literal `U+00B2` superscript after a parenthesised term parses as a function argument.
- `set_option maxHeartbeats 0 in` goes **before** the docstring: a docstring must be followed by a declaration.
- `Finset.single_le_sum` needs `(f := fun n : Nat => (1 : Rat) / n)`. Without the `: Nat`, `f` is inferred over
  `Rat`, the hypothesis becomes `0 <= 1 / (n : Rat)` for arbitrary `n`, and `positivity` fails. The result is
  `f 1 <= sum`, i.e. `1 / (1 : Rat) <= sum`, so close with `simpa using hsum`.
- `Finset.filter_subset_filter` takes the predicate explicitly and breaks on instances. Prove subset goals with
  `Finset.subset_iff.mpr` + `Finset.mem_filter`.
- `n in Finset.Ico 1 X` gives `1 <= n`, not `0 < n`; use `(Finset.mem_Ico.mp hn).1` and
  `Nat.lt_of_lt_of_le Nat.one_pos`.
- `1 < max Y 2` from `2 <= max Y 2`: `Nat.succ_le_iff.mpr hge` (no omega on `Nat.max`).
- `Finset.sum_eq_zero (fun n hn => False.elim ...)` kills a filter when the summand is not zero (`1/n` is not
  `0`), because `False.elim` unifies with any target.

## Files

`targets/CollatzConjecture.collatz_conjecture.R4.H2/h2_bridge.lean` (probe-clean),
`tmp/c23_h2_v2.txt` (its sentinel-ASCII source; edit that and re-run `python tmp/leanio.py decode`).

## Trap: the drop condition does NOT imply convergence (checked 22:04)

Strong induction on 
 looks like it closes the filter: if an iterate m has m^2 < n, then m < n. It does not close. The IH at m needs m's own orbit to drop below sqrt m, and a single big drop from 
 says nothing about the orbit from m. So the filter at  = 1 is exactly Tao's object of study, not a theorem, and H2 is not unconditional. H1 is the true unconditional statement (the integers that NEVER drop below sqrt n have log density 0), which is why the reduction pairs them.
