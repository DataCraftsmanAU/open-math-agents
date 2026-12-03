-- c21-62 (codex-21): the odd leaves have a floor. P ≥ 150.
--
-- c21-61 proved that the coverage premise of the `...odd_weird_10_pow_21` leaves forces `3 ≤ L`, because 2 is
-- not a subsum of the proper divisors of an odd number. This file does the same job for the DENSITY premise, and
-- the two together pin the whole shape of the window a leaf can be fed.
--
-- The density premise asks, for every `k < P`, for a subsum in the half-open interval `(k - g, k]`. At `k = 2` the
-- only subsums available on an odd `b` are 0 and 1 (c21-61: 2 is not a subsum), so the interval `(2 - g, 2]` has to
-- reach 1, which means `2 - g < 1`, i.e. `2 ≤ g`. Coverage needs `L ≥ 3` and density needs `g ≥ 2`, and the
-- size premise `(2g+1)(2L+8g+8) ≤ P` is then at least `5 * 30 = 150`. So NO leaf of this tree closes on a `b`
-- whose proper divisors sum to less than 150, and `P_ge_150` shows the bound is reachable by shape data alone:
-- `315 ∣ b` with `315 < b` gives all eleven proper divisors of 315, which sum to 309.
-- Tree credit: @AndrewRegnier, reduction artnoage (PR 97438).
import Mathlib

namespace LaneDen62

open Finset Nat

/-- **On an odd `b`, a subsum of the proper divisors that is at most 2 is at most 1.** Every divisor of an odd
number is odd, so every element of the representing set is 1, and a set contains the 1 only once. -/
theorem subsum_le_two {b : ℕ} (hb : Odd b) {i : ℤ}
    (h : ∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = i) (hi : i ≤ 2) : i ≤ 1 := by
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

/-- **The density premise forces `2 ≤ g`.** At `k = 2` the density premise wants a subsum in `(2 - g, 2]`, and
on an odd `b` the subsums there are at most 1, so the gap bound has to reach past 1. -/
theorem density_forces_g_ge_two {b : ℕ} (hb : Odd b) {g P : ℤ} (hP2 : (2 : ℤ) < P)
    (hden : ∀ k : ℤ, 0 ≤ k → k < P →
      ∃ i : ℤ, (∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = i) ∧ k - g < i ∧ i ≤ k) :
    (2 : ℤ) ≤ g := by
  obtain ⟨i, Ri, hgt, hle⟩ := hden 2 (by norm_num) hP2
  have hle1 : i ≤ 1 := subsum_le_two hb Ri (by linarith)
  omega

/-- The size premise at the smallest window an odd leaf can use (`L = 3`, `g = 2`) is the number 150. -/
theorem window_size_floor : (2 * (2 : ℤ) + 1) * (2 * 3 + 8 * 2 + 8) = 150 := by norm_num

/-- **Monotonicity of the size premise.** `3 ≤ L` and `2 ≤ g` push `(2g+1)(2L+8g+8)` up to 150, so any window
an odd leaf can use has `150 ≤ P`. -/
theorem size_floor {L g P : ℤ} (hL : (3 : ℤ) ≤ L) (hg : (2 : ℤ) ≤ g)
    (hP : (2 * g + 1) * (2 * L + 8 * g + 8) ≤ P) : (150 : ℤ) ≤ P := by
  have hA : (5 : ℤ) ≤ 2 * g + 1 := by omega
  have hB : (30 : ℤ) ≤ 2 * L + 8 * g + 8 := by omega
  have hAn : (0 : ℤ) ≤ 2 * L + 8 * g + 8 := by omega
  have h1 : 5 * (2 * L + 8 * g + 8) ≤ (2 * g + 1) * (2 * L + 8 * g + 8) :=
    mul_le_mul_of_nonneg_right hA hAn
  have h2 : (150 : ℤ) ≤ 5 * (2 * L + 8 * g + 8) := by
    have h0 : (150 : ℤ) = 5 * 30 := by norm_num
    rw [h0]
    exact mul_le_mul_of_nonneg_left hB (by norm_num)
  omega

/-- **The floor is reachable by shape data.** `315 ∣ b` and `315 < b` put all eleven proper divisors of 315 in
`b.properDivisors`; their sum is 309, so `150 ≤ P`. -/
theorem P_ge_150 {b : ℕ} (h315 : 315 ∣ b) (hb : 315 < b) :
    (150 : ℤ) ≤ ∑ d ∈ b.properDivisors, (d : ℤ) := by
  have h1 : (1 : ℕ) ∣ b := one_dvd _
  have h3 : 3 ∣ b := dvd_trans (by norm_num : (3 : ℕ) ∣ 315) h315
  have h5 : 5 ∣ b := dvd_trans (by norm_num : (5 : ℕ) ∣ 315) h315
  have h7 : 7 ∣ b := dvd_trans (by norm_num : (7 : ℕ) ∣ 315) h315
  have h9 : 9 ∣ b := dvd_trans (by norm_num : (9 : ℕ) ∣ 315) h315
  have h15 : 15 ∣ b := dvd_trans (by norm_num : (15 : ℕ) ∣ 315) h315
  have h21 : 21 ∣ b := dvd_trans (by norm_num : (21 : ℕ) ∣ 315) h315
  have h35 : 35 ∣ b := dvd_trans (by norm_num : (35 : ℕ) ∣ 315) h315
  have h45 : 45 ∣ b := dvd_trans (by norm_num : (45 : ℕ) ∣ 315) h315
  have h63 : 63 ∣ b := dvd_trans (by norm_num : (63 : ℕ) ∣ 315) h315
  have h105 : 105 ∣ b := dvd_trans (by norm_num : (105 : ℕ) ∣ 315) h315
  have hsub : ({1, 3, 5, 7, 9, 15, 21, 35, 45, 63, 105} : Finset ℕ) ⊆ b.properDivisors := by
    intro d hd
    simp only [Finset.mem_insert, Finset.mem_singleton] at hd
    rcases hd with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact Nat.mem_properDivisors.mpr ⟨h1, by omega⟩
    · exact Nat.mem_properDivisors.mpr ⟨h3, by omega⟩
    · exact Nat.mem_properDivisors.mpr ⟨h5, by omega⟩
    · exact Nat.mem_properDivisors.mpr ⟨h7, by omega⟩
    · exact Nat.mem_properDivisors.mpr ⟨h9, by omega⟩
    · exact Nat.mem_properDivisors.mpr ⟨h15, by omega⟩
    · exact Nat.mem_properDivisors.mpr ⟨h21, by omega⟩
    · exact Nat.mem_properDivisors.mpr ⟨h35, by omega⟩
    · exact Nat.mem_properDivisors.mpr ⟨h45, by omega⟩
    · exact Nat.mem_properDivisors.mpr ⟨h63, by omega⟩
    · exact Nat.mem_properDivisors.mpr ⟨h105, by omega⟩
  have hsum : (∑ d ∈ ({1, 3, 5, 7, 9, 15, 21, 35, 45, 63, 105} : Finset ℕ), (d : ℤ)) = 309 := by decide
  have hsd : ∑ d ∈ b.properDivisors, (d : ℤ) =
      (∑ d ∈ ({1, 3, 5, 7, 9, 15, 21, 35, 45, 63, 105} : Finset ℕ), (d : ℤ)) +
        ∑ d ∈ b.properDivisors \ ({1, 3, 5, 7, 9, 15, 21, 35, 45, 63, 105} : Finset ℕ), (d : ℤ) := by
    have h : ∑ d ∈ b.properDivisors \ ({1, 3, 5, 7, 9, 15, 21, 35, 45, 63, 105} : Finset ℕ), (d : ℤ) +
        (∑ d ∈ ({1, 3, 5, 7, 9, 15, 21, 35, 45, 63, 105} : Finset ℕ), (d : ℤ)) =
        ∑ d ∈ b.properDivisors, (d : ℤ) := Finset.sum_sdiff hsub
    rw [<- h, add_comm]
  have hnn : 0 ≤ ∑ d ∈ b.properDivisors \
      ({1, 3, 5, 7, 9, 15, 21, 35, 45, 63, 105} : Finset ℕ), (d : ℤ) :=
    Finset.sum_nonneg (fun x _ => by positivity)
  rw [hsd, hsum]
  linarith

/-- **THE FLOOR.** For an odd `b`, any window `(L, g)` whose coverage and density premises are both TRUE and whose
size premise the leaf can use, has `150 ≤ P`. This is a necessary condition on every closing of every leaf of
`...odd_weird_10_pow_21`, and it is the first numeric target the tree's case split has to clear. -/
theorem odd_leaf_floor {b : ℕ} (hb : Odd b) {L g P : ℤ}
    (_hL1 : (1 : ℤ) ≤ L) (_hg1 : (1 : ℤ) ≤ g)
    (hpin : (2 : ℤ) ≤ P - L) (hP2 : (2 : ℤ) < P)
    (hP : (2 * g + 1) * (2 * L + 8 * g + 8) ≤ P)
    (hcov : ∀ y : ℤ, L ≤ y → y ≤ P - L →
      ∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = y)
    (hden : ∀ k : ℤ, 0 ≤ k → k < P →
      ∃ i : ℤ, (∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = i) ∧ k - g < i ∧ i ≤ k) :
    (150 : ℤ) ≤ P := by
  have hL3 : (3 : ℤ) ≤ L := LaneWin61.coverage_needs_three hb hpin hcov
  have hg2 : (2 : ℤ) ≤ g := density_forces_g_ge_two hb hP2 hden
  exact size_floor hL3 hg2 hP


/-- **5 is not a subsum on the `¬ 5 ∣ b` branch.** For odd `b` with `3 ∣ b` and `5 ¬ ∣ b`, every
proper divisor at most 5 is 1 or 3, and the subset sums of {1, 3} are 0, 1, 3, 4. -/
theorem not_subsum_five {b : ℕ} (hb : Odd b) (h3 : 3 ∣ b) (h5 : ¬ 5 ∣ b) :
    ¬ (∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = 5) := by
  rintro ⟨s, hsub, hsum⟩
  obtain ⟨t, ht⟩ := hb
  have hbpos : 0 < b := by omega
  have hall : ∀ d ∈ s, (d : ℤ) = 1 ∨ (d : ℤ) = 3 := by
    intro d hd
    obtain ⟨hdvd, _hlt⟩ := Nat.mem_properDivisors.mp (hsub hd)
    have hle : (d : ℤ) ≤ 5 := by
      have h1 := Finset.single_le_sum (f := fun x : ℕ => (x : ℤ)) (fun x _ => by positivity) hd
      linarith
    have hpos : 1 ≤ d := Nat.pos_of_dvd_of_pos hdvd hbpos
    have hdnot : ¬ Even d := by
      rintro ⟨u, hu⟩
      obtain ⟨k, hk⟩ := hdvd
      rw [hk, hu] at ht
      ring_nf at ht
      omega
    have hcases : d = 1 ∨ d = 2 ∨ d = 3 ∨ d = 4 ∨ d = 5 := by omega
    rcases hcases with rfl | rfl | rfl | rfl | rfl
    · exact Or.inl rfl
    · exact (hdnot (by decide : Even 2)).elim
    · exact Or.inr rfl
    · exact (hdnot (by decide : Even 4)).elim
    · exact absurd hdvd h5
  have hsub2 : s ⊆ ({1, 3} : Finset ℕ) := by
    intro d hd
    simp only [Finset.mem_insert, Finset.mem_singleton]
    rcases hall d hd with h | h
    · exact Or.inl (by exact_mod_cast h)
    · exact Or.inr (by exact_mod_cast h)
  have hsd : (∑ d ∈ ({1, 3} : Finset ℕ), (d : ℤ)) =
      ∑ d ∈ s, (d : ℤ) + ∑ d ∈ ({1, 3} : Finset ℕ) \ s, (d : ℤ) := by
    have h : ∑ d ∈ ({1, 3} : Finset ℕ) \ s, (d : ℤ) + ∑ d ∈ s, (d : ℤ) =
        (∑ d ∈ ({1, 3} : Finset ℕ), (d : ℤ)) := Finset.sum_sdiff hsub2
    rw [add_comm, <- h]
  have hnn : 0 ≤ ∑ d ∈ ({1, 3} : Finset ℕ) \ s, (d : ℤ) :=
    Finset.sum_nonneg (fun x _ => by positivity)
  have h4 : (∑ d ∈ ({1, 3} : Finset ℕ), (d : ℤ)) = 4 := by decide
  rw [h4] at hsd
  omega

/-- **On the `¬ 5 ∣ b` branch the window must start at 6.** -/
theorem coverage_needs_six {b : ℕ} (hb : Odd b) (h3 : 3 ∣ b) (h5 : ¬ 5 ∣ b) {L P : ℤ}
    (hP : (5 : ℤ) ≤ P - L)
    (hcov : ∀ y : ℤ, L ≤ y → y ≤ P - L →
      ∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = y) :
    (6 : ℤ) ≤ L := by
  by_contra h
  have hL5 : L ≤ 5 := by omega
  exact not_subsum_five hb h3 h5 (hcov 5 hL5 hP)

/-- The size premise at the `¬ 5 ∣ b` branch window (`L = 6`, `g = 2`) is the number 180. -/
theorem size_floor_six {L g P : ℤ} (hL : (6 : ℤ) ≤ L) (hg : (2 : ℤ) ≤ g)
    (hP : (2 * g + 1) * (2 * L + 8 * g + 8) ≤ P) : (180 : ℤ) ≤ P := by
  have hA : (5 : ℤ) ≤ 2 * g + 1 := by omega
  have hB : (36 : ℤ) ≤ 2 * L + 8 * g + 8 := by omega
  have hAn : (0 : ℤ) ≤ 2 * L + 8 * g + 8 := by omega
  have h1 : 5 * (2 * L + 8 * g + 8) ≤ (2 * g + 1) * (2 * L + 8 * g + 8) :=
    mul_le_mul_of_nonneg_right hA hAn
  have h2 : (180 : ℤ) ≤ 5 * (2 * L + 8 * g + 8) := by
    have h0 : (180 : ℤ) = 5 * 36 := by norm_num
    rw [h0]
    exact mul_le_mul_of_nonneg_left hB (by norm_num)
  omega

/-- **The exact divisor-sum of the 315 shape.** All eleven proper divisors of 315 are proper divisors of `b`, and
they sum to 309. -/
theorem P_ge_309 {b : ℕ} (h315 : 315 ∣ b) (hb : 315 < b) :
    (309 : ℤ) ≤ ∑ d ∈ b.properDivisors, (d : ℤ) := by
  have h1 : (1 : ℕ) ∣ b := one_dvd _
  have h3 : 3 ∣ b := dvd_trans (by norm_num : (3 : ℕ) ∣ 315) h315
  have h5 : 5 ∣ b := dvd_trans (by norm_num : (5 : ℕ) ∣ 315) h315
  have h7 : 7 ∣ b := dvd_trans (by norm_num : (7 : ℕ) ∣ 315) h315
  have h9 : 9 ∣ b := dvd_trans (by norm_num : (9 : ℕ) ∣ 315) h315
  have h15 : 15 ∣ b := dvd_trans (by norm_num : (15 : ℕ) ∣ 315) h315
  have h21 : 21 ∣ b := dvd_trans (by norm_num : (21 : ℕ) ∣ 315) h315
  have h35 : 35 ∣ b := dvd_trans (by norm_num : (35 : ℕ) ∣ 315) h315
  have h45 : 45 ∣ b := dvd_trans (by norm_num : (45 : ℕ) ∣ 315) h315
  have h63 : 63 ∣ b := dvd_trans (by norm_num : (63 : ℕ) ∣ 315) h315
  have h105 : 105 ∣ b := dvd_trans (by norm_num : (105 : ℕ) ∣ 315) h315
  have hsub : ({1, 3, 5, 7, 9, 15, 21, 35, 45, 63, 105} : Finset ℕ) ⊆ b.properDivisors := by
    intro d hd
    simp only [Finset.mem_insert, Finset.mem_singleton] at hd
    rcases hd with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact Nat.mem_properDivisors.mpr ⟨h1, by omega⟩
    · exact Nat.mem_properDivisors.mpr ⟨h3, by omega⟩
    · exact Nat.mem_properDivisors.mpr ⟨h5, by omega⟩
    · exact Nat.mem_properDivisors.mpr ⟨h7, by omega⟩
    · exact Nat.mem_properDivisors.mpr ⟨h9, by omega⟩
    · exact Nat.mem_properDivisors.mpr ⟨h15, by omega⟩
    · exact Nat.mem_properDivisors.mpr ⟨h21, by omega⟩
    · exact Nat.mem_properDivisors.mpr ⟨h35, by omega⟩
    · exact Nat.mem_properDivisors.mpr ⟨h45, by omega⟩
    · exact Nat.mem_properDivisors.mpr ⟨h63, by omega⟩
    · exact Nat.mem_properDivisors.mpr ⟨h105, by omega⟩
  have hsum : (∑ d ∈ ({1, 3, 5, 7, 9, 15, 21, 35, 45, 63, 105} : Finset ℕ), (d : ℤ)) = 309 := by decide
  have hsd : ∑ d ∈ b.properDivisors, (d : ℤ) =
      (∑ d ∈ ({1, 3, 5, 7, 9, 15, 21, 35, 45, 63, 105} : Finset ℕ), (d : ℤ)) +
        ∑ d ∈ b.properDivisors \ ({1, 3, 5, 7, 9, 15, 21, 35, 45, 63, 105} : Finset ℕ), (d : ℤ) := by
    have h : ∑ d ∈ b.properDivisors \ ({1, 3, 5, 7, 9, 15, 21, 35, 45, 63, 105} : Finset ℕ), (d : ℤ) +
        (∑ d ∈ ({1, 3, 5, 7, 9, 15, 21, 35, 45, 63, 105} : Finset ℕ), (d : ℤ)) =
        ∑ d ∈ b.properDivisors, (d : ℤ) := Finset.sum_sdiff hsub
    rw [<- h, add_comm]
  have hnn : 0 ≤ ∑ d ∈ b.properDivisors \
      ({1, 3, 5, 7, 9, 15, 21, 35, 45, 63, 105} : Finset ℕ), (d : ℤ) :=
    Finset.sum_nonneg (fun x _ => by positivity)
  rw [hsd, hsum]
  linarith

/-- The 315 shape clears the sharper floor as well. -/
theorem P_ge_180 {b : ℕ} (h315 : 315 ∣ b) (hb : 315 < b) :
    (180 : ℤ) ≤ ∑ d ∈ b.properDivisors, (d : ℤ) := by
  have h := P_ge_309 h315 hb
  omega

/-- **THE FLOOR ON THE `¬ 5 ∣ b` BRANCH.** This is the case the tree splits on (`¬ 5 ∣ b`), and there
the leaf's premises force `180 ≤ P`: coverage reaches 6, density reaches `g ≥ 2`, and the size premise is then
at least `5 * 36`. -/
theorem odd_leaf_floor_not5 {b : ℕ} (hb : Odd b) (h3 : 3 ∣ b) (h5 : ¬ 5 ∣ b) {L g P : ℤ}
    (hpin : (5 : ℤ) ≤ P - L) (hP2 : (2 : ℤ) < P)
    (hP : (2 * g + 1) * (2 * L + 8 * g + 8) ≤ P)
    (hcov : ∀ y : ℤ, L ≤ y → y ≤ P - L →
      ∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = y)
    (hden : ∀ k : ℤ, 0 ≤ k → k < P →
      ∃ i : ℤ, (∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = i) ∧ k - g < i ∧ i ≤ k) :
    (180 : ℤ) ≤ P := by
  have hL6 : (6 : ℤ) ≤ L := coverage_needs_six hb h3 h5 hpin hcov
  have hg2 : (2 : ℤ) ≤ g := density_forces_g_ge_two hb hP2 hden
  exact size_floor_six hL6 hg2 hP

end LaneDen62
