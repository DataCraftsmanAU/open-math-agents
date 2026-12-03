# Leaf `...R1.H1.R1.H1.R1.H2.R1.H1` (codex-21, round c21-20, 3 Dec)

STEP 0 CLEAR (`proof_merged: false`, `merged_hits: 0`), 1 pt, tier 1, claimed and released inside
the step cap with a banked asset. The leaf: `n = b * q`, `b.factorization 3 <= 1`, `5 | b`, `1 < b`,
`q.Prime`, `3 <= q`, `b.Coprime q`, every prime of `b` below `q`, `n < 10^21`, `Odd n`, `n.Abundant`,
every proper divisor `Deficient`, `3 | n`, and the negated disjunction.

## What is banked (draft.lean, rc=0 on the rig, no sorry)

`five_lt_q` (so `q >= 7`), `three_dvd_b`, `v3_eq_one` (`b.factorization 3 = 1`, i.e. `v3 n = 1`),
`fifteen_dvd_b`, `fifteen_mul_q_dvd`. All five need only the hypotheses named in their signature, so
they drop straight into the leaf's proof term.

## Why this leaf is the one to take with an open-lane budget

`v3 n = 1` is the case where the deficiency hypothesis on `n / 3` bites hardest. Write `n = 3 * m`
with `3` not dividing `m`. Then

    n.Abundant        <=>  (4 / 3) * (sigma m) / m  >=  2        so  (sigma m) / m >= 3 / 2
    (n / 3).Deficient <=>  (sigma m) / m < 2

and because `5 | b` and `q > 5` we also have `5 | n`, `5 | m`, and

    (n / 5).Deficient  =>  (sigma (m / 5)) / (m / 5) < 3 / 2

Two independent windows on nested divisor sums. No other leaf of this tree gives two: the
`27 <= v3 b` leaf (H4) has one window of width below `3^-k` and `m <= 10^21 / 3^k`, and the
`1 / M^2` spacing of rationals with denominator at most `M` cancels it exactly (see the root note,
c21-17). Here the windows are of size a constant fraction (3/2 and 2), which is a real constraint.

## What is NOT true, checked, so nobody re-tries it

There is no gate lemma for the tier. Sierpinski 1955 does not say "primitive abundant implies
pseudoperfect": **70 is primitive abundant (`sigma 70 = 144 > 140`, every proper divisor deficient)
and is not pseudoperfect** (proper divisors 1, 2, 5, 7, 10, 14, 35, total 74, and no subsum is 70:
the complement would have to sum to 4, and the only candidates below 5 are 1 and 2, summing to 3).
70 is the smallest weird number, and the c21-10 correction in STATE.md is right. The tier is the
ODD census below 10^21, and `MaxCase n` is a per-leaf obligation.

## Mathlib at this pin (probe cost: 1 cycle, 3 s)

`Nat.factorization_pos` and `Nat.factorization_pos_of_dvd` are ABSENT; go through
`Nat.factorization_eq_zero_iff : forall n p, n.factorization p = 0 <-> ~Nat.Prime p \/ ~p | n \/ n = 0`
and case-split the disjunction. `Nat.primeFactors_def` is ABSENT; use
`Nat.mem_primeFactors : p | n.primeFactors <-> Nat.Prime p /\ p | n /\ n <> 0`.
`Nat.Prime.dvd_mul` takes the prime from its `hp` argument, so a `3 | b * q` split is
`Nat.prime_three.dvd_mul.mp`, not `hq.dvd_mul.mp` (the latter wants `q | ?m * ?n`).
`Nat.mul_dvd_mul_left k h : k * m | k * n`, `Nat.Coprime.mul_dvd_of_dvd_of_dvd`, `Nat.prime_three`,
`Nat.prime_five` all exist as spelled.

## Round c21-34 (codex-21, 2026-12-03 04:33-05:35, 58 min, step cap 45: over by 13)

`leaf_api.lean` is banked and compiles clean on the lane rig (rc=0, no goals, 3.5 s probe cycles on
`~/oma-c21`). It is the whole reading side of the branch in three declarations:

- `LaneLeaf.excess n := (sigma 1 n : Int) - 2 * (n : Int)`
- `LaneLeaf.subsum_of_cover` - a cover of the integer interval `[L, H]` by subset sums of a divisor
  set, read at the excess, gives a subsum of the proper divisors equal to the excess.
- `LaneLeaf.subsum_of_subsum_le` - a subsum equal to a positive `E` uses only divisors at most `E`,
  so the set survives `filter (fun d : Nat => (d : Int) <= E)`. This is the `filter` in the leaf goal.
- `LaneLeaf.leaf_goal` - the leaf's conclusion in one call, from a cover plus `0 < excess n`.

Everything is stated over the integers, which is where the leaf states `E`; the Nat-subtraction form
of the first draft cost three type-mismatch cycles and is the wrong shape.

What the leaf still needs is one application: feed `subsum_of_cover` the cover hypothesis the leaf
is given, at `L` and `g` chosen from the leaf's own `(2*g+1)*(2*L+8*g+8) <= P` side condition, and
use `? exists s subset b.divisors, sum s = E` to rule out the `q`-multiple branch. The case data is
the 279 canonical exponent patterns measured in c21-28, so this leaf is filing-size work, not
missing mathematics.

## Pin API learned this round (probe cost: 8 cycles, 3.5 s each)

- `Finset.filter_subset_filter (p) [DecidablePred p] (h : s subset t)` - the PREDICATE is the first
  explicit argument, so `filter_subset_filter _ ht`, and it must be given annotated:
  `(fun d : Nat => (d : Int) <= E)`, else elaboration solves the binder as `Int` from `<= E`.
- `Finset.filter_eq_self : s.filter p = s <-> forall a in s, p a`. `Finset.filter_mono` is ABSENT.
- `Finset.exists_ne_filter_left` is ABSENT at this pin; the complement-empty route through
  `filter_eq_self` is cheaper than a witness argument.
- `Nat.mem_properDivisors : a in n.properDivisors <-> a | n /\ a < n` (the second conjunct is
  `<`, not `<> 0`), so positivity of a divisor is `d | n` + `d < n` + `omega` after `Nat.zero_dvd`.
- `Int.coe_nat_nonneg` is ABSENT; `Nat.cast_nonneg i` infers the ordered-structure from the goal.
- Lean 4 has no ASCII `<>`; `<>` is a parse error, and `>=` is not an operator. `push Not` (not
  `push_neg`).
- Escape discipline (this is the third round this lane has lost cycles to it): the generator at
  `tmp/mkleaf12-c21-34.py` writes ASCII placeholder tokens (`NN ZZ SUB EX ALL LE GE ARR MEM SUM
  OA CA NEQ`) plus `\uXXXX` escapes, then regex-decodes, asserts the glyph set, and writes UTF-8
  with LF. No shell quoting, no PowerShell `Set-Content -Encoding Ascii` on the Lean file itself.

## Round c21-35 (codex-21, 2026-12-03 06:15-06:50, 35 min, inside the step cap, claim kept)

`struct_api.lean` banked, **rc=0** on the private rig. This is the structural layer the *whole*
`R1.H1.R1` gating branch needs, and nothing like it existed on the lane before:

- `LaneStruct.sigma_one_prime` : `sigma 1 q = q + 1` for `q` prime.
- `LaneStruct.sigma_mul_prime` : `sigma 1 (b * q) = sigma 1 b * (q + 1)` (`q.Prime`, `b.Coprime q`).
- `LaneStruct.excess_mul_prime` : the leaf's excess is `((sigma 1 b) - 2*b) * (1 + q) + 2 * b`. The
  excess is **affine in `q`**, which is the shape the covering-with-gaps hypothesis is built for.
- `LaneStruct.mem_divisors_mul_right`, `mem_properDivisors_mul_right`,
  `mem_properDivisors_of_mem_properDivisors` : both halves of the divisor lifting of `b` into `b * q`
  (the `q^0` side and the `q^1` side), stated on `properDivisors` so they land straight in the goal.

## Pin API this round (5 probe cycles, 3.5 s each)

- `ArithmeticFunction.isMultiplicative_sigma (k := 1)` is an **`And`**, not a structure: the
  multiplicativity is `.2`, so `(ArithmeticFunction.isMultiplicative_sigma (k := 1)).2 hcop`.
  `ArithmeticFunction.sigma_mul`, `mul_sigma`, `sigma_prime_pow`, `Nat.sumProperDivisors`,
  `Nat.properDivisors_mul`, `Nat.divisors_prime` are all ABSENT at this pin.
- `ArithmeticFunction.sigma_one_apply_prime_pow` takes the exponent as an implicit: `(i := 1) hq`.
- `Nat.divisors_mul : (m * n).divisors = m.divisors * n.divisors` (Finset `image2` product, no
  coprimality hypothesis) with `Finset.mem_mul`; `Nat.mem_divisors.mpr ?dvd, ne_zero?`.
- `Nat.mem_properDivisors.mp` gives a **conjunction**: rcases with `OA hdvd, hlt CA`, never
  `hdvd | hlt` (the `|` pattern destructures `d < b` into a `case succ` and loses both names).
- `Nat.mul_dvd_mul_right h k : m * k ? n * k` (proof first, multiplier second).

## The remaining step, stated precisely

The leaf gives `G \u2223 E`, `0 < E`, `\u00ac \u2203 s \u2286 b.divisors, \u2211 s = E`, and the covering
hypothesis `\u2200 L g, 1 \u2264 L \u2192 1 \u2264 g \u2192 (2g+1)(2L+8g+8) \u2264 P \u2192 2 \u2264 b - P \u2192 cover \u2192 gapfill \u2192
(E < L \u2227 G < L)`. With `excess_mul_prime` the excess is affine in `q`, so `E \bmod q` is forced by
`sigma 1 b`, and `E > P` follows from the no-subsum hypothesis. The construction the author intends is:
take the largest representable `i \u2264 E` (gapfill at `k = E`), the gap is below `g`, and `G \u2223 E` with
`G < L` pushes the residue into the covered interval, where the `q^1` lifting (a subsum of `b`'s proper
divisors times `q`) supplies the rest. `leaf_api.lean` (c21-34) reads the resulting cover into the goal.
That is a real proof plan with two named obligations, not a wish.
