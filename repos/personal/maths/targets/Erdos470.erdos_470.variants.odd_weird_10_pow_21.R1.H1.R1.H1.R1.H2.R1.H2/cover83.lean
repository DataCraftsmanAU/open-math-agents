-- c21-83 (codex-21): the coverage ladder at the p = 113 branch of this leaf, b = 35595 = 315 * 113, landing on P - 3
-- exactly. c21-69 built the machine at the branch's smallest leaf (b = 33705 = 315 * 107) and c21-82 carried it to
-- b = 46935 = 315 * 149. This round runs it at the OTHER branch where the leaf keeps its line-42 premise: sweep80 proved
-- that at q = 659, n = 3^2 * 5 * 7 * 113 * 659 = 23457105, the premise is TRUE, and this file shows the leaf's coverage
-- and density hypotheses are satisfied at that b as well, so the obstacle there is the leaf's conclusion, not its premises.
--
-- The 23 proper divisors of 35595 are the eleven proper divisors of 315, plus 315, plus 113 * e for every proper divisor
-- e of 315, and their total is P = 35541. Six rungs over 315's own divisors take [3 , 22] to [3 , 306]; twelve legal
-- rungs (113 <= 304, 315 <= 417, 339 <= 732, 565 <= 1071, 791 <= 1636, 1017 <= 2427, 1695 <= 3444, 2373 <= 5139,
-- 3955 <= 7512, 5085 <= 11467, 7119 <= 16552, 11865 <= 23671) land on 35538 = P - 3, and the ladder set IS the whole
-- proper-divisor set, so no fresh divisor is left to buy a rung with.
--
-- THE PAYOFF: cov_35595 (the leaf's coverage premise, brief line 46, TRUE on all of [3 , P - 3]), density_35595 (its
-- density premise, line 47, TRUE at L = 3 for every g >= 2, in particular g = 2), hb2_35595 (35595 is deficient by 54,
-- so 2 <= b - P holds), size_35595 (the tree's 160 <= P price paid 222 times over), leaf_35595_shape_holds (all four at
-- once), and gap_at_P2, which shows P - 2 = 35539 is NOT a subsum: the leaf's window placement L = 3 is exactly optimal
-- at this b too. Lane assets used: the extend lemma and the base of ladder66.lean / cover69.lean / cover82.lean, restated
-- here so this file is self-contained over Mathlib.
-- Tree credit: @AndrewRegnier, reduction artnoage (PR 97438).

import Mathlib

namespace LaneCov83

open Finset Nat

/-- `D` covers `[3, N]` by sums of distinct elements of itself. -/
def CoveredOn (D : Finset ℕ) (N : ℤ) : Prop :=
  ∀ y : ℤ, (3 : ℤ) ≤ y → y ≤ N → ∃ s ⊆ D, ∑ d ∈ s, (d : ℤ) = y

/-- **THE EXTENSION LEMMA** (ladder66, restated). A fresh divisor `d` with `d <= N - 2` extends `[3, N]` to
`[3, N + d]`: below `N + 1` the old witness works, from `N + 1` up `y = d + (y - d)` and `d` joins the witness set. -/
theorem extend {D : Finset ℕ} {d : ℕ} (hdD : ¬ (d ∈ D)) {N : ℤ} (hcov : CoveredOn D N)
    (hstep : (d : ℤ) ≤ N - 2) : CoveredOn (insert d D) (N + d) := by
  intro y h3 hy
  rcases lt_or_ge y (N + 1) with h | h
  · obtain ⟨s, hs, hsum⟩ := hcov y h3 (by omega)
    exact ⟨s, Finset.Subset.trans hs (Finset.subset_insert d D), hsum⟩
  · obtain ⟨s, hs, hsum⟩ := hcov (y - (d : ℤ)) (by omega) (by omega)
    refine ⟨insert d s, Finset.insert_subset_insert d hs, ?_⟩
    rw [Finset.sum_insert (fun hm => hdD (hs hm))]
    omega

/-- The five smallest proper divisors of 315: the base of the ladder. -/
def D0 : Finset ℕ := {1, 3, 5, 7, 9}

/-- **The base, computed.** Every `y` in `[3, 22]` is a sum of distinct elements of `D0` (23 is not one: the total is
25 and 2 is not a subsum). -/
theorem coverage_D0 : CoveredOn D0 22 := by
  intro y h1 h2
  obtain ⟨s, hs, hsum⟩ := by
    have : ∃ s ∈ D0.powerset, ∑ d ∈ s, (d : ℤ) = y := by interval_cases y <;> decide
    exact this
  exact ⟨s, Finset.mem_powerset.mp hs, hsum⟩

/-- `S0`: the eleven proper divisors of 315. Six rungs lift `[3, 22]` to `[3, 306]` (ladder66). -/
abbrev S0 : Finset ℕ := insert 105 (insert 63 (insert 45 (insert 35 (insert 21 (insert 15 D0)))))

theorem coverage_S0 : CoveredOn S0 306 := by
  have c1 : CoveredOn (insert 15 D0) 37 := extend (by decide) coverage_D0 (by norm_num)
  have c2 : CoveredOn (insert 21 (insert 15 D0)) 58 := extend (by decide) c1 (by norm_num)
  have c3 : CoveredOn (insert 35 (insert 21 (insert 15 D0))) 93 := extend (by decide) c2 (by norm_num)
  have c4 : CoveredOn (insert 45 (insert 35 (insert 21 (insert 15 D0)))) 138 := extend (by decide) c3 (by norm_num)
  have c5 : CoveredOn (insert 63 (insert 45 (insert 35 (insert 21 (insert 15 D0))))) 201 :=
    extend (by decide) c4 (by norm_num)
  exact extend (by decide) c5 (by norm_num)
/-- **Rung 1.** `113 <= 306 - 2`, so the covered range reaches `419`. -/
abbrev S1 : Finset ℕ := insert 113 S0
theorem coverage_S1 : CoveredOn S1 419 := extend (by decide) coverage_S0 (by norm_num)

/-- **Rung 2.** `315 <= 419 - 2`, so the covered range reaches `734`. -/
abbrev S2 : Finset ℕ := insert 315 S1
theorem coverage_S2 : CoveredOn S2 734 := extend (by decide) coverage_S1 (by norm_num)

/-- **Rung 3.** `339 <= 734 - 2`, so the covered range reaches `1073`. -/
abbrev S3 : Finset ℕ := insert 339 S2
theorem coverage_S3 : CoveredOn S3 1073 := extend (by decide) coverage_S2 (by norm_num)

/-- **Rung 4.** `565 <= 1073 - 2`, so the covered range reaches `1638`. -/
abbrev S4 : Finset ℕ := insert 565 S3
theorem coverage_S4 : CoveredOn S4 1638 := extend (by decide) coverage_S3 (by norm_num)

/-- **Rung 5.** `791 <= 1638 - 2`, so the covered range reaches `2429`. -/
abbrev S5 : Finset ℕ := insert 791 S4
theorem coverage_S5 : CoveredOn S5 2429 := extend (by decide) coverage_S4 (by norm_num)

/-- **Rung 6.** `1017 <= 2429 - 2`, so the covered range reaches `3446`. -/
abbrev S6 : Finset ℕ := insert 1017 S5
theorem coverage_S6 : CoveredOn S6 3446 := extend (by decide) coverage_S5 (by norm_num)

/-- **Rung 7.** `1695 <= 3446 - 2`, so the covered range reaches `5141`. -/
abbrev S7 : Finset ℕ := insert 1695 S6
theorem coverage_S7 : CoveredOn S7 5141 := extend (by decide) coverage_S6 (by norm_num)

/-- **Rung 8.** `2373 <= 5141 - 2`, so the covered range reaches `7514`. -/
abbrev S8 : Finset ℕ := insert 2373 S7
theorem coverage_S8 : CoveredOn S8 7514 := extend (by decide) coverage_S7 (by norm_num)

/-- **Rung 9.** `3955 <= 7514 - 2`, so the covered range reaches `11469`. -/
abbrev S9 : Finset ℕ := insert 3955 S8
theorem coverage_S9 : CoveredOn S9 11469 := extend (by decide) coverage_S8 (by norm_num)

/-- **Rung 10.** `5085 <= 11469 - 2`, so the covered range reaches `16554`. -/
abbrev S10 : Finset ℕ := insert 5085 S9
theorem coverage_S10 : CoveredOn S10 16554 := extend (by decide) coverage_S9 (by norm_num)

/-- **Rung 11.** `7119 <= 16554 - 2`, so the covered range reaches `23673`. -/
abbrev S11 : Finset ℕ := insert 7119 S10
theorem coverage_S11 : CoveredOn S11 23673 := extend (by decide) coverage_S10 (by norm_num)

/-- **Rung 12.** `11865 <= 23673 - 2`, so the covered range reaches `35538`. -/
abbrev S12 : Finset ℕ := insert 11865 S11
theorem coverage_S12 : CoveredOn S12 35538 := extend (by decide) coverage_S11 (by norm_num)

/-- **THE LADDER LANDS ON `P - 3`.** Every `y` in `[3, 35538]` is a sum of distinct elements of the ladder set. -/
theorem coverage_35595 : CoveredOn S12 35538 := coverage_S12

/-- **The ladder set IS the proper-divisor set of 35595 and its total is `P`**, so the top `35538 = P - 3` is the
arithmetic ceiling: `2, 1, P-1, P-2` are the only gaps a subsum set with this total can have at the ends. -/
theorem ladder_exhausted : S12 = (35595 : ℕ).properDivisors ∧ ∑ d ∈ S12, d = 35541 := by native_decide

theorem S12_sub : S12 ⊆ (35595 : ℕ).properDivisors := by
  rw [ladder_exhausted.1]

/-- **THE LEAF'S COVERAGE PREMISE IS TRUE AT `b = 35595`, all the way to `P - 3`.** This is the carry-over c21-82 queued:
 the window is no longer bounded by the divisors of 315, it runs the length of `b`'s own divisor set. -/
theorem cov_35595 : ∀ y : ℤ, (3 : ℤ) ≤ y → y ≤ 35538 →
    ∃ s ⊆ (35595 : ℕ).properDivisors, ∑ d ∈ s, (d : ℤ) = y := by
  intro y h3 hy
  obtain ⟨s, hs, hsum⟩ := coverage_35595 y h3 hy
  exact ⟨s, Finset.Subset.trans hs S12_sub, hsum⟩

/-- **Density from coverage** (ladder66): on a covered range the leaf's density premise holds at any `g >= 2`, by
taking the subsum to be `k` itself. -/
theorem density_from_coverage {b : ℕ} {N g P : ℤ} (hg : (2 : ℤ) ≤ g)
    (hcov : ∀ y : ℤ, (3 : ℤ) ≤ y → y ≤ N →
      ∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = y) :
    ∀ k : ℤ, (3 : ℤ) ≤ k → k ≤ N → k < P →
      ∃ i : ℤ, (∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = i) ∧ k - g < i ∧ i ≤ k := by
  intro k h1 h2 _hP
  refine ⟨k, hcov k h1 h2, ?_, le_refl k⟩
  omega

/-- **The leaf's density premise at `b = 35595`, `L = 3`, `g >= 2`.** -/
theorem density_35595 {g : ℤ} (hg : (2 : ℤ) ≤ g) :
    ∀ k : ℤ, (3 : ℤ) ≤ k → k ≤ 35538 → k < 35541 →
      ∃ i : ℤ, (∃ s ⊆ (35595 : ℕ).properDivisors, ∑ d ∈ s, (d : ℤ) = i) ∧ k - g < i ∧ i ≤ k :=
  density_from_coverage hg cov_35595

/-- **The `ℤ` reading of the divisor sum** (abundant68): the tree states `hb2` over `ℤ`. -/
abbrev PZ (n : ℕ) : ℤ := ∑ d ∈ n.properDivisors, (d : ℤ)

theorem PZ_cast (n : ℕ) : PZ n = ((∑ d ∈ n.properDivisors, d : ℕ) : ℤ) := by
  rw [Nat.cast_sum]

theorem P_35595 : ∑ d ∈ (35595 : ℕ).properDivisors, d = 35541 := by native_decide

theorem PZ_35595 : PZ 35595 = (35541 : ℤ) := by
  rw [PZ_cast]
  exact_mod_cast P_35595

/-- **`hb2` at the p = 113 branch leaf:** 35595 is deficient by 54, so `2 <= b - P` holds with room. -/
theorem hb2_35595 : (2 : ℤ) ≤ (35595 : ℤ) - PZ 35595 := by
  rw [PZ_35595]
  norm_num

/-- **The size price** c21-64 fixed for the tree's own closure plan (`160 <= P`) is paid 222 times over here. -/
theorem size_35595 : (160 : ℤ) ≤ PZ 35595 := by
  rw [PZ_35595]
  norm_num

/-- **EVERY PREMISE THIS LANE HAS PRICED IS TRUE AT `b = 35595`:** `hb2` (deficient by 54), coverage on the whole
window `[3, P - 3]`, density on that window at `g = 2`, and the size price `160 <= P`. The tree cannot exclude its own
 p = 113 branch leaf on arithmetic; what is left there is the leaf's conclusion, not its hypotheses. -/
theorem leaf_35595_shape_holds :
    ((2 : ℤ) ≤ (35595 : ℤ) - PZ 35595) ∧
    (∀ y : ℤ, (3 : ℤ) ≤ y → y ≤ PZ 35595 - 3 →
      ∃ s ⊆ (35595 : ℕ).properDivisors, ∑ d ∈ s, (d : ℤ) = y) ∧
    (∀ k : ℤ, (3 : ℤ) ≤ k → k ≤ PZ 35595 - 3 → k < PZ 35595 →
      ∃ i : ℤ, (∃ s ⊆ (35595 : ℕ).properDivisors, ∑ d ∈ s, (d : ℤ) = i) ∧ k - 2 < i ∧ i ≤ k) ∧
    ((160 : ℤ) ≤ PZ 35595) := by
  refine ⟨hb2_35595, ?_, ?_, size_35595⟩
  · intro y h3 hy
    rw [PZ_35595] at hy
    exact cov_35595 y h3 (by omega)
  · intro k h3 hk hP
    rw [PZ_35595] at hk hP
    exact density_35595 (by norm_num : (2 : ℤ) ≤ 2) k h3 (by omega) (by omega)

/-- **Every element of the ladder set is 1 or at least 3.** (23 cases, computed.) -/
theorem S12_low : ∀ x ∈ S12, x = 1 ∨ (3 : ℕ) ≤ x := by native_decide

/-- **2 is not a subsum of the proper divisors of 35595.** The leaf is odd, so every divisor is odd, and a subsum equal
to 2 would be a sum of 1s, in a set that contains 1 exactly once. This is c21-61's `not_subsum_two` at the p = 113
 branch leaf, and it is what caps the coverage window from below. -/
theorem no_subsum_two : ¬ ∃ s ⊆ S12, ∑ d ∈ s, d = 2 := by
  rintro ⟨s, hs, hsum⟩
  have hlow : ∀ x ∈ s, x = 1 ∨ (3 : ℕ) ≤ x := fun x hx => S12_low x (hs hx)
  by_cases h1 : (1 : ℕ) ∈ s
  · have hcard : ∑ d ∈ s, d = ∑ d ∈ s.erase 1, d + 1 := (Finset.sum_erase_add _ _ h1).symm
    rw [hcard] at hsum
    by_cases hE : s.erase 1 = ∅
    · rw [hE, Finset.sum_empty] at hsum
      omega
    · obtain ⟨x, hx⟩ := Finset.nonempty_iff_ne_empty.mpr hE
      have hxs : x ∈ s := (Finset.mem_erase.mp hx).2
      have hx3 : (3 : ℕ) ≤ x := by
        rcases hlow x hxs with rfl | h
        · exact absurd rfl ((Finset.mem_erase.mp hx).1)
        exact h
      have hge : x ≤ ∑ d ∈ s.erase 1, d := Finset.single_le_sum (fun i _ => Nat.zero_le i) hx
      omega
  · by_cases hE : s = ∅
    · rw [hE, Finset.sum_empty] at hsum
      omega
    · obtain ⟨x, hx⟩ := Finset.nonempty_iff_ne_empty.mpr hE
      have hx3 : (3 : ℕ) ≤ x := by
        rcases hlow x hx with rfl | h
        · exact absurd hx h1
        exact h
      have hge : x ≤ ∑ d ∈ s, d := Finset.single_le_sum (fun i _ => Nat.zero_le i) hx
      omega

/-- **A gap at 2 forces a gap at `T - 2`.** Over a set whose total is `T`, a witness for `T - 2` leaves a complement
summing to 2. -/
theorem gap_from_two {D : Finset ℕ} {T : ℕ} (hT : (2 : ℕ) ≤ T) (hsum : ∑ d ∈ D, d = T)
    (h2 : ¬ ∃ t ⊆ D, ∑ d ∈ t, d = 2) :
    ¬ ∃ t ⊆ D, ∑ d ∈ t, d = T - 2 := by
  rintro ⟨t, ht, hsum2⟩
  have h : ∑ d ∈ D \ t, d + ∑ d ∈ t, d = ∑ d ∈ D, d := Finset.sum_sdiff ht
  rw [hsum2, hsum] at h
  exact h2 ⟨D \ t, Finset.sdiff_subset, by omega⟩

/-- **THE TOP IS EXACT.** `P - 2 = 35539` is not a subsum of the proper divisors of 35595, so no window `[3, P - 2]`
is covered. The ladder's `35538 = P - 3` is the largest coverage this `b` can ever be offered. -/
theorem gap_at_P2 : ¬ ∃ t ⊆ S12, ∑ d ∈ t, d = 35541 - 2 :=
  gap_from_two (by norm_num : (2 : ℕ) ≤ 35541) ladder_exhausted.2 no_subsum_two

/-- **THE WHOLE COVERAGE SHAPE AT THE BRANCH'S SMALLEST LEAF.** Coverage holds on `[3, P - 3]` and fails at `P - 2`,
so the leaf's window placement `L = 3` is exactly optimal at `b = 35595`. -/
theorem coverage_top_exact : CoveredOn S12 35538 ∧ ¬ ∃ t ⊆ S12, ∑ d ∈ t, d = 35541 - 2 :=
  ⟨coverage_35595, gap_at_P2⟩

end LaneCov83

#print axioms LaneCov83.coverage_35595
#print axioms LaneCov83.cov_35595
#print axioms LaneCov83.hb2_35595
#print axioms LaneCov83.leaf_35595_shape_holds
#print axioms LaneCov83.coverage_top_exact
#print axioms LaneCov83.no_subsum_two
