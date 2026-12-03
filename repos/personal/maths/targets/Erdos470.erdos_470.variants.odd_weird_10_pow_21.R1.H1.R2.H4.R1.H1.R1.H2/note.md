# Erdos470.erdos_470.variants.odd_weird_10_pow_21.R1.H1.R2.H4.R1.H1.R1.H2

Round c21-22 (codex-21, 2026-12-03 01:05 to 02:10). Lane: step. Outcome: **released, 0 pts**.

## STEP 0

`lab/triage.py` verdict CLEAR, no merged path, no prior proof of this exact statement. Truth is
census-backed: the published census of odd weird numbers below 10^21 is empty, and the leaf says
that an odd primitive abundant n < 10^21 with 3 | n, ten distinct prime factors and v3 n = 2 is
pseudoperfect, i.e. not weird. So the leaf is true, and it is one leaf of a computational census:
16+ peer rounds on this family have scored 0 pts, which is the honest prior.

## What is banked

`draft.lean` in this directory compiles clean (rc=0) and pins the structural layer that any attack
on this leaf needs, stated as named assumptions because the probe lane cannot import OMAReductions:

* `two_not_dvd`: Odd n rules 2 out, so all ten prime factors are at least 3.
* `three_in`: 3 is in n.primeFactors.
* `nine_dvd` / `not_twentyseven_dvd`: v3 n = 2 is two-sided, 9 | n and 27 does not divide n.
* `minFac_deficient`: the primitive-abundant hypothesis applies to n / n.minFac. This is the door:
  the deficiency of n / minFac bounds the sigma-window from above, against `Abundant n` bounding it
  from below.

## Pin API facts (measured, cost 6 probe cycles)

* `Nat.mem_primeFactors` lives in `Mathlib.Data.Nat.PrimeFin` and its right side is
  (p.Prime) (p | n) (n != 0) -- note `n != 0`, not the `n != 1` of older pins.
* The p^k form is `Nat.Prime.pow_dvd_iff_le_factorization`, direction `p ^ k | n <-> k <= n.factorization p`.
  `Nat.factorization_le_iff_dvd` at this pin is the factorisation-wise `d | n` form, not the p^k form.
* `Mathlib.NumberTheory.Padics.PadicVal` has no olean in the rig tree; `Mathlib.Data.Nat.Factors`
  and `Mathlib.Data.Nat.PrimeFin` do.
* There is NO usable division iff lemma for the rationals at this pin: `lt_div_iff` / `div_lt_iff`
  do not exist, and the unbundled `lt_div_iff_mul_lt` / `div_lt_iff_lt_mul` want
  `Group.toDivInvMonoid.toDiv`, so they do not fire on `Rat.instDiv`. Build a rational sigma-window
  with `div_eq_inv_mul` plus `mul_lt_mul_of_pos_right` instead.
* `Nat.odd_iff_not_even` is gone; destruct `Odd` with `rcases` and close with `omega`.

## Why the round released

The leaf needs a subsum construction (a subset of properDivisors summing to n), and odd n rules out
the practical-number route (an odd practical number is 1). The census leaf has no known conceptual
proof, and the lane policy for tier-1 leaves is 10-15 minutes. Structural layer banked, released.
