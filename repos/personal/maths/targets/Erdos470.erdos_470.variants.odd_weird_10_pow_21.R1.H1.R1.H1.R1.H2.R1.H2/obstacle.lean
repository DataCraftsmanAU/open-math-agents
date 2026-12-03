-- c21-43 (codex-21): the obstacle at the Erdos470 gating leaves (tier 1, $10 root).
--
-- The lane's plan (rounds c21-37/38) was: the leaf goal follows from `Pseudoperfect b` by the proved
-- `LaneQ.goal_of_pseudoperfect`, with the missing literature input named as Sierpinski 1955. This
-- file shows the obligation is UNREACHABLE from the leaf's own hypotheses, which is the honest reason
-- nine rounds handed these leaves back. The leaf carries
--   `∀ d ∈ n.properDivisors, Nat.Deficient d`
-- and `b` is a proper divisor of `n = b * q`, so `b` is deficient. At this pin
--   `Nat.Deficient n` unfolds to `∑ i ∈ n.properDivisors, i < n`
-- while `Nat.Pseudoperfect n` asks for a subset of `n.properDivisors` summing to `n`, so deficiency
-- forbids pseudoperfectness outright: the witness construction `b.divisors + q * (a subsum complement
-- of b)` needs `b` abundant, and the leaf hypothesis rules that out for every proper divisor of `n`.
-- Mathlib also lacks Sierpinski's theorem here: the `Pseudoperfect` API is the definition,
-- `Nat.Weird`, `not_pseudoperfect_iff_forall`, `Perfect.pseudoperfect`, `Prime.not_pseudoperfect`.
import Mathlib

namespace LaneObs

open Finset Nat

/-- `b` is a proper divisor of `n` when it divides `n` strictly. -/
theorem mem_properDivisors_of_dvd_lt {b n : ℕ} (hbd : b ∣ n) (hblt : b < n) :
    b ∈ n.properDivisors := Nat.mem_properDivisors.mpr ⟨ hbd, hblt ⟩

/-- **A deficient number is not pseudoperfect.** Deficiency bounds the sum of ALL proper divisors
below `n`; pseudoperfectness asks a subset of them to reach `n`. -/
theorem not_pseudo_of_deficient {b : ℕ} (h : Nat.Deficient b) : ¬ Nat.Pseudoperfect b := by
  rw [Nat.not_pseudoperfect_iff_forall]
  refine Or.inr (fun s hs hsum => ?_)
  have hlt : ∑ i ∈ b.properDivisors, i < b := h
  have hle : ∑ i ∈ s, i ≤ ∑ i ∈ b.properDivisors, i :=
    Finset.sum_le_sum_of_subset hs
  omega

/-- **The obstacle.** Under the leaf's deficiency hypothesis, the cofactor `b` is not pseudoperfect. -/
theorem leaf_b_not_pseudo {b n : ℕ} (hbd : b ∣ n) (hblt : b < n)
    (hdef : ∀ d ∈ n.properDivisors, Nat.Deficient d) : ¬ Nat.Pseudoperfect b :=
  not_pseudo_of_deficient (hdef _ (mem_properDivisors_of_dvd_lt hbd hblt))

/-- **Consequence for the lane.** The leaf hypothesis set is consistent with the goal being unreachable
by the pseudoperfect route: no leaf of this family can be closed by `LaneQ.goal_of_pseudoperfect`. -/
theorem leaf_goal_not_of_pseudo {b n : ℕ} (hbd : b ∣ n) (hblt : b < n)
    (hdef : ∀ d ∈ n.properDivisors, Nat.Deficient d)
    (hgoal : Nat.Pseudoperfect b) : False := leaf_b_not_pseudo hbd hblt hdef hgoal

end LaneObs
