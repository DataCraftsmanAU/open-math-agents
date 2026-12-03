-- c21-59 (codex-21): the coverage premise of the Erdos470 leaves, read through the c21-58 deficient-b bridge.
-- The tier's remaining work collapses to ONE inequality, `q * (b - P) ≤ P`, and one interval placement.
-- Lane assets used: engine.lean (LaneStruct, LaneLeaf), qside.lean (LaneQ), deficient58.lean (LaneDef58).
-- Tree credit: @AndrewRegnier, reduction artnoage (PR 97438).
import Mathlib

namespace LaneCov59

open Finset Nat

/-- The proper divisors sit inside the divisors. -/
theorem properDivisors_subset_divisors {b : ℕ} (hb : 0 < b) : b.properDivisors ⊆ b.divisors := by
  intro d hd
  obtain ⟨hdvd, hlt⟩ := Nat.mem_properDivisors.mp hd
  exact Nat.mem_divisors.mpr ⟨hdvd, by omega⟩

/-- A subsum of the proper divisors is a subsum of the divisors. -/
theorem subsums_mono_divisors {b : ℕ} (hb : 0 < b) {y : ℤ}
    (h : ∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = y) :
    ∃ s ⊆ b.divisors, ∑ d ∈ s, (d : ℤ) = y := by
  obtain ⟨s, hsub, hsym⟩ := h
  exact ⟨s, hsub.trans (properDivisors_subset_divisors hb), hsym⟩

/-- **(D2) is the left half of (D1)'s interval.** `b ≤ E` holds exactly when `q * (b - P) ≤ P`: the leaf's
excess is `E = (P + b) - q * (b - P)`, so the filter bound and the subsum bound are the SAME inequality. -/
theorem b_le_excess_iff {b q : ℕ} (hq : q.Prime) (hb : 1 < b) (hcop : b.Coprime q) :
    (b : ℤ) ≤ (sigma 1 (b * q) : ℤ) - 2 * ((b * q : ℕ) : ℤ) ↔
      (q : ℤ) * ((b : ℤ) - ∑ d ∈ b.properDivisors, (d : ℤ)) ≤ ∑ d ∈ b.properDivisors, (d : ℤ) := by
  have hkey : (sigma 1 (b * q) : ℤ) - 2 * ((b : ℤ) * (q : ℤ)) =
      (∑ d ∈ b.properDivisors, (d : ℤ)) + (b : ℤ) -
        (q : ℤ) * ((b : ℤ) - ∑ d ∈ b.properDivisors, (d : ℤ)) := by
    rw [<- Nat.cast_mul]
    exact LaneDef58.excess_eq_deficiency hq hb hcop
  rw [Nat.cast_mul]
  exact ⟨fun h => by linarith, fun h => by linarith⟩

/-- **The leaf goal from the coverage premise (the deficient-b route, closed form).** Give the gap case its
`L` and the coverage premise its interval, and the leaf's goal follows with NO further work: the coverage
premise supplies (D1) at `y := q * (b - P)`, the same interval gives (D2) by `b_le_excess_iff`, and
`LaneDef58.goal_of_deficiency_subsum` assembles the cover as `b.divisors` minus that subsum. Everything the
leaves of `Erdos470...odd_weird_10_pow_21` still owe is now the side data of this one statement: `1 ≤ L`,
`L ≤ q * (b - P)`, and `q * (b - P) ≤ P - L`. -/
theorem goal_of_coverage_deficiency {b q : ℕ} (hq : q.Prime) (hb : 1 < b) (hcop : b.Coprime q)
    (hE : 0 < (sigma 1 (b * q) : ℤ) - 2 * ((b * q : ℕ) : ℤ))
    {L : ℤ} (hL : 1 ≤ L)
    (hcov : ∀ y : ℤ, L ≤ y → y ≤ (∑ d ∈ b.properDivisors, (d : ℤ)) - L →
      ∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = y)
    (hlow : L ≤ (q : ℤ) * ((b : ℤ) - ∑ d ∈ b.properDivisors, (d : ℤ)))
    (hhigh : (q : ℤ) * ((b : ℤ) - ∑ d ∈ b.properDivisors, (d : ℤ)) ≤
      (∑ d ∈ b.properDivisors, (d : ℤ)) - L) :
    ∃ s ⊆ (b * q).properDivisors.filter (fun d : ℕ =>
        (d : ℤ) ≤ (sigma 1 (b * q) : ℤ) - 2 * ((b * q : ℕ) : ℤ)),
      ∑ d ∈ s, (d : ℤ) = (sigma 1 (b * q) : ℤ) - 2 * ((b * q : ℕ) : ℤ) := by
  obtain ⟨C, hCp, hCs⟩ := hcov _ hlow hhigh
  have hC : C ⊆ b.divisors := hCp.trans (properDivisors_subset_divisors (by omega))
  have hbE : (b : ℤ) ≤ (sigma 1 (b * q) : ℤ) - 2 * ((b * q : ℕ) : ℤ) :=
    (b_le_excess_iff hq hb hcop).mpr (by linarith)
  exact LaneDef58.goal_of_deficiency_subsum hq hb hcop hE hbE C hC hCs


/-- The c21-58 cover, as a raw identity: drop from `b.divisors` a subsum of `q * (b - P)` and what is left sums
to the leaf's excess. -/
theorem sum_divisors_sdiff_eq_excess {b q : ℕ} (hq : q.Prime) (hb : 1 < b) (hcop : b.Coprime q)
    (C : Finset ℕ) (hC : C ⊆ b.divisors)
    (hCsum : ∑ d ∈ C, (d : ℤ) = (q : ℤ) * ((b : ℤ) - ∑ d ∈ b.properDivisors, (d : ℤ))) :
    ∑ d ∈ b.divisors \ C, (d : ℤ) = (sigma 1 (b * q) : ℤ) - 2 * ((b * q : ℕ) : ℤ) := by
  have hsd : ∑ d ∈ b.divisors \ C, (d : ℤ) =
      ∑ d ∈ b.divisors, (d : ℤ) - ∑ d ∈ C, (d : ℤ) := by
    have h : (∑ d ∈ b.divisors \ C, (d : ℤ)) + ∑ d ∈ C, (d : ℤ) =
        ∑ d ∈ b.divisors, (d : ℤ) := Finset.sum_sdiff hC
    omega
  rw [hsd, hCsum, LaneQ.sum_divisors_eq hb]
  exact (LaneDef58.excess_eq_deficiency hq hb hcop).symm

/-- **(D1) is unattainable in a leaf.** A subsum of `b.divisors` equal to `q * (b - P)` makes `E` itself a
subsum of `b.divisors`, and every leaf of `Erdos470...odd_weird_10_pow_21` carries
`¬ ∃ s ⊆ b.divisors, ∑ s = E` as a hypothesis. So `LaneDef58.goal_of_deficiency_subsum` is a true shape
lemma whose (D1) premise no leaf can supply: the cover has to be built on the `q`-side, which is what the
coverage route of `goal_of_coverage_deficiency` does. -/
theorem d1_unattainable_in_a_leaf {b q : ℕ} (hq : q.Prime) (hb : 1 < b) (hcop : b.Coprime q)
    (hnot : ¬ ∃ s ⊆ b.divisors,
        ∑ d ∈ s, (d : ℤ) = (sigma 1 (b * q) : ℤ) - 2 * ((b * q : ℕ) : ℤ)) :
    ¬ ∃ C ⊆ b.divisors,
      ∑ d ∈ C, (d : ℤ) = (q : ℤ) * ((b : ℤ) - ∑ d ∈ b.properDivisors, (d : ℤ)) := by
  rintro ⟨C, hC, hCs⟩
  exact hnot ⟨b.divisors \ C, Finset.sdiff_subset,
    sum_divisors_sdiff_eq_excess hq hb hcop C hC hCs⟩

end LaneCov59
