-- c21-64 (codex-21): the price of the tree's OWN closure plan. P >= 160 and 2E <= P.
--
-- The tree closes its leaves with `LaneSkel.false_of_density` (banked c21-43), which feeds the density premise the
-- window `L := E` and reads off `E < E`. c21-63 proved the excess `E` is EVEN and at least 4, so that is the plan's
-- cheapest legal instance. This file prices it: the leaf's size premise stated at `L := E` is
-- `(2g+1)(2E+8g+8) <= P`, and with `4 <= E` (c21-63) and `2 <= g` (c21-62, from the density premise at k = 2) that
-- product is at least `5 * 32 = 160`. The plan also needs its window `[E, P - E]` to be legal, i.e. `2E <= P`.
-- So every leaf that closes by its own plan does so on a `b` whose proper-divisor sum clears 160, and `P_ge_309`
-- (c21-62) shows the 315 shape clears it with room.
-- Lane assets used: engine.lean, qside.lean (LaneQ), window61.lean (LaneWin61), floor62.lean (LaneDen62),
-- excess63.lean (LaneExc63).
-- Tree credit: @AndrewRegnier, reduction artnoage (PR 97438).
import Mathlib

namespace LanePlan64

open Finset Nat

/-- The cost of the `L := E` plan at its cheapest legal excess (`E = 4`, `g = 2`) is the number 160. -/
theorem plan_cost_at_four : (2 * (2 : ℤ) + 1) * (2 * 4 + 8 * 2 + 8) = 160 := by norm_num

/-- **The plan's cost is monotone in both `E` and `g`.** `4 <= E` and `2 <= g` give
`160 <= (2g+1)(2E+8g+8)`. -/
theorem plan_cost_ge {E g : ℤ} (hE : (4 : ℤ) ≤ E) (hg : (2 : ℤ) ≤ g) :
    (160 : ℤ) ≤ (2 * g + 1) * (2 * E + 8 * g + 8) := by
  have h5 : (5 : ℤ) ≤ 2 * g + 1 := by omega
  have h32 : (32 : ℤ) ≤ 2 * E + 8 * g + 8 := by omega
  have hEn : (0 : ℤ) ≤ 2 * E + 8 * g + 8 := by omega
  have h1 : 5 * (2 * E + 8 * g + 8) ≤ (2 * g + 1) * (2 * E + 8 * g + 8) :=
    mul_le_mul_of_nonneg_right h5 hEn
  have h2 : (160 : ℤ) ≤ 5 * (2 * E + 8 * g + 8) := by
    have h0 : (160 : ℤ) = 5 * 32 := by norm_num
    rw [h0]
    exact mul_le_mul_of_nonneg_left h32 (by norm_num)
  omega

/-- **The plan's size premise costs `P`.** With `4 <= E`, `2 <= g` and the leaf's size premise stated at
`L := E`, the plan needs `160 <= P`. -/
theorem plan_size_floor {E g P : ℤ} (hE : (4 : ℤ) ≤ E) (hg : (2 : ℤ) ≤ g)
    (hP : (2 * g + 1) * (2 * E + 8 * g + 8) ≤ P) : (160 : ℤ) ≤ P := by
  have hcost : (160 : ℤ) ≤ (2 * g + 1) * (2 * E + 8 * g + 8) := plan_cost_ge hE hg
  omega

/-- **The plan needs the excess under half of `P`.** Its coverage premise is asked for the window `[E, P - E]`,
which is legal only where `E <= P - E`; that is exactly `2E <= P`. -/
theorem plan_needs_two_excess_le_P {E P : ℤ} (hwin : E ≤ P - E) : (2 : ℤ) * E ≤ P := by omega

/-- **THE PRICE OF THE PLAN, AT A LEAF.** For an odd `b`, an odd prime `q` coprime to it, and the leaf's own four
premises stated at the plan's window `L := E`: the closing of the leaf costs `160 <= P`, and its window costs
`2E <= P`. Both bounds come out of the leaf's premises, not out of an assumption. -/
theorem leaf_plan_floor {b q : ℕ} (hb : Odd b) (hq : q.Prime) (hb1 : 1 < b) (hcop : b.Coprime q)
    (hqo : Odd q) {E g P : ℤ}
    (hEdef : E = (sigma 1 (b * q) : ℤ) - 2 * ((b * q : ℕ) : ℤ))
    (hEP : (2 : ℤ) ≤ P - E) (hP2 : (2 : ℤ) < P) (hwin : E ≤ P - E)
    (hcov : ∀ y : ℤ, E ≤ y → y ≤ P - E →
      ∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = y)
    (hden : ∀ k : ℤ, 0 ≤ k → k < P →
      ∃ i : ℤ, (∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = i) ∧ k - g < i ∧ i ≤ k)
    (hP : (2 * g + 1) * (2 * E + 8 * g + 8) ≤ P) :
    (160 : ℤ) ≤ P ∧ (2 : ℤ) * E ≤ P := by
  have hE4 : (4 : ℤ) ≤ E := LaneExc63.leaf_excess_ge_four hq hb1 hcop hb hqo hEdef hEP hcov
  have hg2 : (2 : ℤ) ≤ g := LaneDen62.density_forces_g_ge_two hb hP2 hden
  refine ⟨plan_size_floor hE4 hg2 hP, plan_needs_two_excess_le_P hwin⟩

/-- **The price is payable.** The 315 shape reaches `P = 309` by divisor data alone, so the `160 <= P` the plan
costs is not a vacuous bound: there are `b` whose divisor sums clear it. -/
theorem plan_floor_met_by_315 {b : ℕ} (h315 : 315 ∣ b) (hb : 315 < b) :
    (160 : ℤ) ≤ ∑ d ∈ b.properDivisors, (d : ℤ) :=
  le_trans (by norm_num : (160 : ℤ) ≤ 309) (LaneDen62.P_ge_309 h315 hb)

end LanePlan64
