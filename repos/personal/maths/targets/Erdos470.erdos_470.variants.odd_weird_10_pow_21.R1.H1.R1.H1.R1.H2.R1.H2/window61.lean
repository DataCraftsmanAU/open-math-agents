-- c21-61 (codex-21): how low can the Erdos470 leaves' coverage window start? Not below 3.
--
-- Every leaf of `...odd_weird_10_pow_21` is an ODD tree: `Odd n`, `3 ≤ q`, `b.Coprime q`, so `b` is odd too.
-- Then `2` is never a subsum of the proper divisors of `b`: every divisor of an odd number is odd, so a subsum of
-- 2 would have to be 1 + 1, and the divisors form a SET. The corollary fixes the shape of every window this lane
-- can ever feed the leaves' density premise: a coverage premise that reaches down to 2 is FALSE, so a window the
-- leaves can use has `3 ≤ L`, and its size premise at g = 1 is the number 66 (not the 54 of the L = 1 window,
-- whose arithmetic `window60.lean` already discharges).
-- Tree credit: @AndrewRegnier, reduction artnoage (PR 97438).
import Mathlib

namespace LaneWin61

open Finset Nat

/-- **2 is not a subsum of the proper divisors of an odd number.** Every divisor of an odd number is odd, so a
subsum equal to 2 is a sum of copies of 1, and the divisors are a set: at most one copy. -/
theorem not_subsum_two {b : ℕ} (hb : Odd b) :
    ¬ (∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = 2) := by
  intro h
  obtain ⟨s, hsub, hsum⟩ := h
  obtain ⟨t, ht⟩ := hb
  have hbpos : 0 < b := by omega
  have hall : ∀ d ∈ s, (d : ℤ) = 1 := by
    intro d hd
    obtain ⟨hdvd, _hlt⟩ := Nat.mem_properDivisors.mp (hsub hd)
    have hle : (d : ℤ) ≤ 2 := by
      have h1 := Finset.single_le_sum (f := fun x : ℕ => (x : ℤ)) (fun x _ => by positivity) hd
      linarith
    have hpos : 1 ≤ d := Nat.pos_of_dvd_of_pos hdvd hbpos
    have hdnot : ¬ Even d := by
      rintro ⟨u, hu⟩
      obtain ⟨k, hk⟩ := hdvd
      rw [hk, hu] at ht
      ring_nf at ht
      omega
    have hd1 : d = 1 := by
      rcases (show d = 1 ∨ d = 2 by omega) with h | h
      · exact h
      · rw [h] at hdnot
        exact absurd (by decide : Even 2) hdnot
    exact_mod_cast hd1
  have hs1 : s ⊆ ({1} : Finset ℕ) := by
    intro d hd
    rw [Finset.mem_singleton]
    exact_mod_cast hall d hd
  have hcard : ∑ d ∈ s, (d : ℤ) = (s.card : ℤ) := by
    rw [Finset.sum_congr rfl hall, Finset.sum_const, nsmul_eq_mul, mul_one]
  have hcardle : (s.card : ℤ) ≤ 1 := by
    have hc : s.card ≤ ({1} : Finset ℕ).card := Finset.card_le_card hs1
    rw [Finset.card_singleton] at hc
    exact_mod_cast hc
  omega

/-- **A coverage premise that reaches down to 2 is false on an odd `b`.** -/
theorem coverage_window_excludes_two {b : ℕ} (hb : Odd b) {L P : ℤ}
    (hL : L ≤ 2) (hP : (2 : ℤ) ≤ P - L)
    (hcov : ∀ y : ℤ, L ≤ y → y ≤ P - L →
      ∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = y) : False :=
  not_subsum_two hb (hcov 2 hL hP)

/-- **The window must start at 3 or above.** For an odd `b`, a coverage premise that really covers 2 forces
`3 ≤ L`: the leaves' `hcov` obligation lives at `L ≥ 3`, never at the L = 1 window. -/
theorem coverage_needs_three {b : ℕ} (hb : Odd b) {L P : ℤ} (hP : (2 : ℤ) ≤ P - L)
    (hcov : ∀ y : ℤ, L ≤ y → y ≤ P - L →
      ∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = y) :
    (3 : ℤ) ≤ L := by
  by_contra h
  exact coverage_window_excludes_two hb (by omega) hP hcov

/-- The size premise at the smallest window an odd leaf can use (`L = 3`, `g = 1`) is the number 66. -/
theorem window_three_size : (2 * (1 : ℤ) + 1) * (2 * 3 + 8 * 1 + 8) = 66 := by norm_num

/-- **The size bound the odd leaves need.** `45 ∣ b` and `45 < b` put all six divisors of 45 in
`b.properDivisors`; their sum is 78, so `66 ≤ P` holds, and the density premise's size condition is satisfied
at `L = 3`, `g = 1`. -/
theorem P_ge_66 {b : ℕ} (h45 : 45 ∣ b) (hb : 45 < b) :
    (66 : ℤ) ≤ ∑ d ∈ b.properDivisors, (d : ℤ) := by
  have h3 : 3 ∣ b := dvd_trans (by norm_num : (3 : ℕ) ∣ 45) h45
  have h5 : 5 ∣ b := dvd_trans (by norm_num : (5 : ℕ) ∣ 45) h45
  have h9 : 9 ∣ b := dvd_trans (by norm_num : (9 : ℕ) ∣ 45) h45
  have h15 : 15 ∣ b := dvd_trans (by norm_num : (15 : ℕ) ∣ 45) h45
  have hsub : ({1, 3, 5, 9, 15, 45} : Finset ℕ) ⊆ b.properDivisors := by
    intro d hd
    simp only [Finset.mem_insert, Finset.mem_singleton] at hd
    rcases hd with rfl | rfl | rfl | rfl | rfl | rfl
    · exact Nat.mem_properDivisors.mpr ⟨one_dvd _, by omega⟩
    · exact Nat.mem_properDivisors.mpr ⟨h3, by omega⟩
    · exact Nat.mem_properDivisors.mpr ⟨h5, by omega⟩
    · exact Nat.mem_properDivisors.mpr ⟨h9, by omega⟩
    · exact Nat.mem_properDivisors.mpr ⟨h15, by omega⟩
    · exact Nat.mem_properDivisors.mpr ⟨h45, by omega⟩
  have hsum : (∑ d ∈ ({1, 3, 5, 9, 15, 45} : Finset ℕ), (d : ℤ)) = 78 := by decide
  have hsd : ∑ d ∈ b.properDivisors, (d : ℤ) =
      (∑ d ∈ ({1, 3, 5, 9, 15, 45} : Finset ℕ), (d : ℤ)) +
        ∑ d ∈ b.properDivisors \ ({1, 3, 5, 9, 15, 45} : Finset ℕ), (d : ℤ) := by
    have h : ∑ d ∈ b.properDivisors \ ({1, 3, 5, 9, 15, 45} : Finset ℕ), (d : ℤ) +
        (∑ d ∈ ({1, 3, 5, 9, 15, 45} : Finset ℕ), (d : ℤ)) =
        ∑ d ∈ b.properDivisors, (d : ℤ) := Finset.sum_sdiff hsub
    rw [<- h, add_comm]
  have hnn : 0 ≤ ∑ d ∈ b.properDivisors \ ({1, 3, 5, 9, 15, 45} : Finset ℕ), (d : ℤ) :=
    Finset.sum_nonneg (fun x _ => by positivity)
  rw [hsd, hsum]
  linarith

end LaneWin61
