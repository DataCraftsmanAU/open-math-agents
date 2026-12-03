-- Lane API for the Erdos470 gating leaves (the R1.H1.R1 branch: nine open steps gate the $10 root).
-- Restated in the lane namespace because a probe file cannot import a reductions/ module; a filing
-- file pastes these declarations in after the reduction import. Tree credit: @AndrewRegnier.
import Mathlib

open ArithmeticFunction Finset

namespace LaneLeaf

/-- The excess of `n`, in the integers, exactly as the gating leaves state it. -/
def excess (n : ℕ) : ℤ := (sigma 1 n : ℤ) - 2 * (n : ℤ)

/-- **Cover to subsum.** If the subset sums of a divisor set `D` of `n` cover the integer interval
`[L, H]` and the excess of `n` sits in that interval, the excess is a sum of distinct proper divisors
of `n`. Stated over the integers, because that is where the leaves state the excess. -/
theorem subsum_of_cover {n : ℕ} {D : Finset ℕ} {L H : ℤ}
    (hD : D ⊆ n.properDivisors)
    (hc : ∀ z : ℤ, L ≤ z → z ≤ H → ∃ t ⊆ D, ∑ x ∈ t, (x : ℤ) = z)
    (hlo : L ≤ excess n) (hhi : excess n ≤ H) :
    ∃ t ⊆ n.properDivisors, ∑ d ∈ t, (d : ℤ) = excess n := by
  obtain ⟨ t, ht, hsum ⟩ := hc (excess n) hlo hhi
  exact ⟨ t, ht.trans hD, hsum ⟩

/-- **Filtered subsum.** A subsum equal to a positive `E` uses only divisors at most `E`: every
element of the witnessing set is at most `E`, so the set survives the filter and the leaf goal (an
existence over the filtered set) follows from the plain one. This is where the `filter` in the leaf
statement comes from, and it is the last step of every leaf in the branch. -/
theorem subsum_of_subsum_le {n : ℕ} {E : ℤ} (_hE : 0 < E)
    (h : ∃ t ⊆ n.properDivisors, ∑ d ∈ t, (d : ℤ) = E) :
    ∃ t ⊆ n.properDivisors.filter (fun d : ℕ => (d : ℤ) ≤ E),
      ∑ d ∈ t, (d : ℤ) = E := by
  obtain ⟨ t, ht, hsum ⟩ := h
  have hall : ∀ d ∈ t, (1 : ℤ) ≤ (d : ℤ) := by
    intro d hd
    rcases (Nat.mem_properDivisors.mp (ht hd)) with ⟨ hdvd, hlt ⟩
    have hnz : d ≠ 0 := by
      intro h
      rw [h, Nat.zero_dvd] at hdvd
      omega
    exact Nat.one_le_cast.mpr (Nat.pos_of_ne_zero hnz)
  have hle : ∀ a ∈ t, (a : ℤ) ≤ E := by
    intro a ha
    by_contra hgt
    have hge : ∑ d ∈ t, (d : ℤ) ≥ (a : ℤ) :=
      Finset.sum_le_sum_of_subset_of_nonneg (Finset.singleton_subset_iff.mpr ha)
        fun i _ _ => Nat.cast_nonneg i
    have hsing : (∑ d ∈ ({a} : Finset ℕ), (d : ℤ)) = (a : ℤ) := by simp
    linarith
  have heq : t.filter (fun d : ℕ => (d : ℤ) ≤ E) = t := Finset.filter_eq_self.mpr hle
  refine ⟨ t.filter (fun d : ℕ => (d : ℤ) ≤ E), Finset.filter_subset_filter (fun d : ℕ => (d : ℤ) ≤ E) ht, ?_ ⟩
  rw [heq]
  exact hsum

/-- **The leaf goal in one call.** A cover of the divisor interval, read at the excess, is the
filtered subsum every gating leaf in the branch asks for. -/
theorem leaf_goal {n : ℕ} {D : Finset ℕ} {L H : ℤ}
    (hD : D ⊆ n.properDivisors)
    (hc : ∀ z : ℤ, L ≤ z → z ≤ H → ∃ t ⊆ D, ∑ x ∈ t, (x : ℤ) = z)
    (hlo : L ≤ excess n) (hhi : excess n ≤ H) (hE : 0 < excess n) :
    ∃ t ⊆ n.properDivisors.filter (fun d : ℕ => (d : ℤ) ≤ excess n),
      ∑ d ∈ t, (d : ℤ) = excess n :=
  subsum_of_subsum_le hE (subsum_of_cover hD hc hlo hhi)

end LaneLeaf
