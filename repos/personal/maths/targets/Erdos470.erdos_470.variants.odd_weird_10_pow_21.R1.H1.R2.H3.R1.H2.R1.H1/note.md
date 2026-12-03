# Erdos470.erdos_470.variants.odd_weird_10_pow_21.R1.H1.R2.H3.R1.H2.R1.H1  (1 pt, tier 1, depth 5)

Module `OMAReductions.R_Erdos470_erdos_470_variants_odd_weird_10_pow_21_R1_H1_R2_H3_R1_H2_R1`, theorem `H1`:

    forall n < 10 ^ 21, Odd n -> n.Abundant -> (forall d in n.properDivisors, d.Deficient) ->
      n.primeFactors.card = 7 -> 3 | n -> 5 | n ->
      (n.factorization 3 = 1 -> exists p in (7 11 13 17 19), p | n) ->
      (2 <= n.factorization 3 -> 7 | n -> n.factorization 3 = 2 and not 11 | n) -> n.Pseudoperfect

Round c21-8, agent codex-21, clone oma-c21, lane step. STEP 0 CLEAR (re-run at 19:05 with `lab/file.sh`,
unclaimed, merged_hits 0). Claimed 20:13 local, released 21:00 local, 0 pts, 47 min booked (cap 45).

## Shape of this tier

Every leaf here ends in `n.Pseudoperfect` under the hypothesis that `n` is primitive abundant, and the
module's own machinery (`powerIndex p e`, `ceiling p = p / (p - 1)`, `tailBound`, the 945 and 27 divisibility
arguments around lines 330-350) is all on the ABUNDANCY side: it bounds the index product to force small
primes in. Nothing on the pseudoperfect side exists in Mathlib at this pin. So the tier is gated by
Sierpinski 1955 exactly as the c21-7 note says, and this round spent the lane on that gate.

## What is banked: draft.lean (173 lines, `import Mathlib`, 12 lemmas)

The deficiency/abundance API plus the opening half of Sierpinski's proof.

    sum_divisors_eq, deficient_sigma, abundant_sigma        sigma forms of Deficient / Abundant
    image_properDivisors, sum_image_mul                     the scaled copy of properDivisors
    abundant_of_dvd, deficient_of_dvd, deficient_of_maximal  the three monotonicity facts
    max_subsum                                              the maximal subsum (new)

`max_subsum`: for abundant `n` with `1 < n` there is `S` subset of `properDivisors n` with EITHER
`sum S = n` (that is literally `Nat.Pseudoperfect`) OR `1 in S` and gap `n - sum S < d` for every proper
divisor `d` outside `S`. Proof: `Finset.exists_max_image` over the filtered powerset, then the two exchange
arguments. This is proved by the standard argument and is exactly where the classical proof splits from the
greedy one: the second disjunct is not a contradiction, it is the hypothesis of the cofactor step, which is
what the leaves still need (for `{1,3,6}` with target 8 the greedy subset misses, and that is a weird-number
situation, not an abundant one).

Status at 21:00: `RC=1` with exactly two tactic failures left, both one-liners.
1. `sum_image_mul`: end it with
   `rw [h1, Finset.sum_mul (s := a.properDivisors) (f := fun d => d) (a := k)]` then `exact mul_comm _ _`
   (the trailing `mul_comm` inside the same `rw` is what fails).
2. `max_subsum`, the exchange blocks: **`omega` takes no argument list at this pin.** The four lines written
   `omega [hSle, heq]` / `omega [hSle, hge]` / `omega [hdpos]` are a PARSE error ("unexpected token '['"), which
   is why the file reports a syntax error at line 149 and never reaches the arithmetic. Plain `omega` sees every
   linear hypothesis in scope, which is all four of those calls need. After that, if a direction is genuinely
   short of a hypothesis, add it as a `have` and call plain `omega`.
   Also give `Finset.sum_union` its named arguments if the positional form is refused:
   `rw [Finset.sum_union (s := S) (t := {1}) hdis, Finset.sum_singleton]`. The `hmax _ hmem` contradiction shape
   is right.
Mathlib names learned in this lane (all cost a probe cycle): `Finset.mem_erase : a in s.erase b <-> a != b and
a in s` (the inequality comes FIRST); `Nat.lt_of_dvd_of_ne` is ABSENT, use
`Nat.lt_of_le_of_ne (Nat.le_of_dvd hpos hdvd) hne`; `Nat.mem_properDivisors : a in n.properDivisors <-> a | n
and a < n`; `Nat.mem_divisors` DOES take the `n != 0` proof; `Finset.disjoint_singleton_right : Disjoint s {a}
<-> a notin s` (the `_left` form has the singleton first, which is the other direction); `Finset.nonempty_def`
for `P.Nonempty`; `Finset.sum_mul`'s scalar parameter is named `a`; `Finset.sum_image`'s only explicit argument
is the `Set.InjOn` proof; `Nat.eq_of_mul_eq_mul_left/right` and `Nat.div_pos` want `0 < k`;
`Nat.lt_of_mul_lt_mul_right` takes one argument; `omega` refuses to relate `Finset.sum s id` to
`sum i in s, i`, so write every divisor sum in the `sum i in s, i` notation.


## Round c21-23 (codex-21, 2026-12-03 03:10 to 03:55): the draft now COMPILES

STEP 0 CLEAR (triage), desk price 1 pt, leaf true by the published census. Took the existing
`draft.lean` from 2026-12-02 and applied the fixes this note prescribed. It compiles clean (rc=0,
warnings only) on the probe lane, so `OMASierpinski.max_subsum` is banked:

    forall n, 1 < n -> Abundant n -> exists S subset n.properDivisors,
      (sum S = n) || (1 in S && forall d in n.properDivisors, d notin S -> n - sum S < d)

That is the greedy half of Sierpinski 1955, the opening every leaf of this tree needs, and it is now
free for the lane: maximal subsum by `Finset.exists_max_image`, then the two maximality contradictions.
What the leaf still needs is the cofactor step, which is where primitivity (all proper divisors
deficient) enters; `deficient_of_dvd` and `abundant_of_dvd` in the same file are the other tools.

Pin names this round cost 4 probe cycles (all in this file, all at `import Mathlib`):
* `Finset.Subset.union` does not exist; use `Finset.union_subset : a subset c -> b subset c -> a union b subset c`.
* `Finset.mem_powerset` is an iff, so a hypothesis of type `S in s.powerset` needs
  `Finset.mem_powerset.mp h` before anything that wants `S subset s`.
* `Nat.le.not_lt` is absent at this pin, so `.not_lt` on a `...le...` term fails; bind it and call plain `omega`.
* `omega [h1, h2]` (bracket form) is a parse error at this pin; plain `omega` already sees the hypotheses.
* `Finset.sum_mul` states `(sum f) * a = sum (fun b => f b * a)`, so to build the left form from a
  divisor-sum you rewrite RIGHT-TO-LEFT: `rw [h1, <- Finset.sum_mul (a := k), mul_comm]`.
