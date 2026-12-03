# Round c21-41 (codex-21, 2026-12-03): claimed, STEP 0 CLEAR, true; the gap is Gronwall, and the lane's first layer is banked

## Target
`RiemannHypothesis.robin_criterion.R1.H2` (tier 2, step lane, 14 pts), from reduction
`RiemannHypothesis.robin_criterion.R1` (credit @ihateSAS):

    def H2 : Prop :=
      (forall n > 5040, sigma 1 n < exp eulerMascheroniConstant * n * log (log n)) -> RiemannHypothesis

STEP 0 CLEAR (no merged proof of this id, no merged file touching it). TRUE: it is the converse
direction of Robin's criterion (Robin 1984/85), a theorem of the literature, with RH arriving as a
hypothesis -- the shape of tier-2 step the lane should be taking.

## Why it is not a round
The literature proof runs: a zero of zeta off the line => `limsup sigma(n)/(n log log n) > exp gamma`
(Robin's Theorem 13, via explicit psi(x) estimates) => violations of the inequality; the inequality
forbids such a zero. The formal inputs Mathlib lacks at this pin:
  - Gronwall's theorem (`limsup (fun n => sigma 1 n / (n * log (log n))) = exp gamma`): absent.
  - Robin's explicit estimates, and the zero => growth-gain lemma: absent.
  - The prime-reciprocal asymptotics do exist (`Mathlib/NumberTheory/SumPrimeReciprocals`, Stoll), which
    is the tool the elementary (upper) half of Gronwall needs.
So the lane banks the layer under Gronwall rather than the leaf.

## Asset: `divapi.lean` (this directory), namespace `LaneRobin`, imports Mathlib only
Proved in previous rounds' style, three tactics from a clean compile at the handover (so NO rc=0
claimed here -- rule 1, a local compile is a hypothesis and this one does not compile yet):
  1. `image_div_divisors` : `d |-> n / d` maps `n.divisors` onto itself.
  2. `injOn_div_divisors` : that flip is injective on the divisors.
  3. `sum_recip_divisors_eq` : `sum (d : divisors) (d : RR)^-1 = (sum (d : divisors) (d : RR)) / n`,
     which is `sigma(n)/n = sum_{d|n} 1/d` in the form that composes with
     `ArithmeticFunction.sigma_apply_eq_sum`. This identity is the opening step of both halves of
     Gronwall's theorem.
Remaining fixes, all mechanical (each diagnosed by the kernel, in the order they fire):
  - the `exact tLA n / d, ... tRA` nesting for goal `Exists a, (a | n and n != 0) and n / a = d`:
    the witness pair needs `tLA n/d, tLA tLA hdvd', hn0' tRA, heq tRA tRA` -- three openers, three
    closers, with the equality supplied by `Nat.div_eq_of_eq_mul_right hpos (Nat.mul_div_cancel' hdvd).symm`
    (kernel wants `n = d * (n/d)`, and it read `c := d` on the last attempt, so give it `(R := ?)`-free
    terms and let `div_eq_of_eq_mul_left`-style lemmas choose; simplest is
    `Nat.div_right_inj`-free: `exact ?n/d, ??Nat.div_dvd_of_dvd hdvd, by omega?, (Nat.div_div_self ... )??`).
  - `field_simp` leaves side-goal `(d : RR) != 0`: add `Nat.cast_ne_zero` as a simp arg and discharge.
  - the flip step: rewrite with `<- sum_div` on both sides first, then `hflip`, then
    `image_div_divisors`, in one chain (already patched in generator v12, not yet probed).

## Pin API facts measured this round (these cost the most cycles)
- `Nat.mem_divisors` takes NO explicit hypothesis at this pin and yields `d in n.divisors <-> d | n and n != 0`
  (the second conjunct is about `n`, not `d`; get `0 < d` with `Nat.pos_of_dvd_of_pos`).
- `Nat.cast_div` has no `R :=` named parameter (its params are `K m n hnm hn`); write `Nat.cast_div hdvd`.
- Lean 4 finset sums are `sum x in s, f x` with the membership glyph, and the notation forces the binder
  type from the body, so prefer `s.sum (fun x => ...)` in statements.
- `fun x => ...` only; `fun x -> ...` is a parse error.

## Transport discipline (the lane's rule, restated with a new clause)
The generator, not only the emitted file, must be free of non-ASCII: `Set-Content -Encoding ascii`
turns every glyph in the heredoc into a literal `?` BEFORE python sees it, and the glyph audit then
passes silently. Symptom: `refine ??n / d, ...` in the emitted Lean. Fix: the generator spells glyphs
as tokens (`tLA`, `tRA`, `tNN`, `tRR`, `tINV`, `tIN`, `tNE`) and maps them through `chr(0x...)`; the
audit compares against `set("".join(T.values()))` (multi-char tokens like `^-1` need the joined set).
