-- c21-69 (codex-21): the coverage ladder REBUILT on the divisors of the leaf itself, landing on P - 3 exactly.
--
-- c21-68 proved that the `315 | b` branch of this leaf starts at b = 33705 = 315 * 107, and that a leaf there has
-- P b >= 33063, which left ladder66 (top 306, `window_covered` stated for P <= 309) two orders of magnitude short of
-- the leaf it was built to cover. This file does the rebuild at the smallest instance of the branch. The 23 proper
-- divisors of 33705 are the eleven proper divisors of 315, plus 315, plus 107 * e for every proper divisor e of 315,
-- and their total is 33687 = P. ladder66's `extend` runs over the twelve new ones legally: 107 <= 304, 315 <= 411,
-- 321 <= 726, 535 <= 1047, 749 <= 1582, 963 <= 2331, 1605 <= 3294, 2247 <= 4899, 3745 <= 7146, 4815 <= 10891,
-- 6741 <= 15706, 11235 <= 22447. The top is 306 + 33378 = 33684 = P - 3, and that is the arithmetic ceiling: the
-- ladder set IS the whole proper-divisor set, so no fresh divisor is left to buy a rung with.
--
-- The payoff is cov_33705: the leaf's coverage premise is TRUE on [3, P - 3] at b = 33705, with density_33705 handing
-- over the density premise, and leaf_33705_shape_holds putting hb2 (deficient by 18) and the size price 160 <= P
-- beside them. Every premise this lane has priced is satisfied by that b, so the tree cannot exclude its own smallest
-- branch leaf on arithmetic. Lane assets used: the `extend` lemma and the base of ladder66.lean, restated here so this
-- file is self-contained over Mathlib.
-- Tree credit: @AndrewRegnier, reduction artnoage (PR 97438).
import Mathlib

namespace LaneCov69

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
/-- **Rung 1.** `107 <= 306 - 2`, so the covered range reaches `413`. -/
abbrev S1 : Finset ℕ := insert 107 S0
theorem coverage_S1 : CoveredOn S1 413 := extend (by decide) coverage_S0 (by norm_num)

/-- **Rung 2.** `315 <= 413 - 2`, so the covered range reaches `728`. -/
abbrev S2 : Finset ℕ := insert 315 S1
theorem coverage_S2 : CoveredOn S2 728 := extend (by decide) coverage_S1 (by norm_num)

/-- **Rung 3.** `321 <= 728 - 2`, so the covered range reaches `1049`. -/
abbrev S3 : Finset ℕ := insert 321 S2
theorem coverage_S3 : CoveredOn S3 1049 := extend (by decide) coverage_S2 (by norm_num)

/-- **Rung 4.** `535 <= 1049 - 2`, so the covered range reaches `1584`. -/
abbrev S4 : Finset ℕ := insert 535 S3
theorem coverage_S4 : CoveredOn S4 1584 := extend (by decide) coverage_S3 (by norm_num)

/-- **Rung 5.** `749 <= 1584 - 2`, so the covered range reaches `2333`. -/
abbrev S5 : Finset ℕ := insert 749 S4
theorem coverage_S5 : CoveredOn S5 2333 := extend (by decide) coverage_S4 (by norm_num)

/-- **Rung 6.** `963 <= 2333 - 2`, so the covered range reaches `3296`. -/
abbrev S6 : Finset ℕ := insert 963 S5
theorem coverage_S6 : CoveredOn S6 3296 := extend (by decide) coverage_S5 (by norm_num)

/-- **Rung 7.** `1605 <= 3296 - 2`, so the covered range reaches `4901`. -/
abbrev S7 : Finset ℕ := insert 1605 S6
theorem coverage_S7 : CoveredOn S7 4901 := extend (by decide) coverage_S6 (by norm_num)

/-- **Rung 8.** `2247 <= 4901 - 2`, so the covered range reaches `7148`. -/
abbrev S8 : Finset ℕ := insert 2247 S7
theorem coverage_S8 : CoveredOn S8 7148 := extend (by decide) coverage_S7 (by norm_num)

/-- **Rung 9.** `3745 <= 7148 - 2`, so the covered range reaches `10893`. -/
abbrev S9 : Finset ℕ := insert 3745 S8
theorem coverage_S9 : CoveredOn S9 10893 := extend (by decide) coverage_S8 (by norm_num)

/-- **Rung 10.** `4815 <= 10893 - 2`, so the covered range reaches `15708`. -/
abbrev S10 : Finset ℕ := insert 4815 S9
theorem coverage_S10 : CoveredOn S10 15708 := extend (by decide) coverage_S9 (by norm_num)

/-- **Rung 11.** `6741 <= 15708 - 2`, so the covered range reaches `22449`. -/
abbrev S11 : Finset ℕ := insert 6741 S10
theorem coverage_S11 : CoveredOn S11 22449 := extend (by decide) coverage_S10 (by norm_num)

/-- **Rung 12.** `11235 <= 22449 - 2`, so the covered range reaches `33684`. -/
abbrev S12 : Finset ℕ := insert 11235 S11
theorem coverage_S12 : CoveredOn S12 33684 := extend (by decide) coverage_S11 (by norm_num)

/-- **THE LADDER LANDS ON `P - 3`.** Every `y` in `[3, 33684]` is a sum of distinct elements of the ladder set. -/
theorem coverage_33705 : CoveredOn S12 33684 := coverage_S12

/-- **The ladder set IS the proper-divisor set of 33705 and its total is `P`**, so the top `33684 = P - 3` is the
arithmetic ceiling: `2, 1, P-1, P-2` are the only gaps a subsum set with this total can have at the ends. -/
theorem ladder_exhausted : S12 = (33705 : ℕ).properDivisors ∧ ∑ d ∈ S12, d = 33687 := by native_decide

theorem S12_sub : S12 ⊆ (33705 : ℕ).properDivisors := by
  rw [ladder_exhausted.1]

/-- **THE LEAF'S COVERAGE PREMISE IS TRUE AT `b = 33705`, all the way to `P - 3`.** This is the rebuild c21-68 asked
for: the window is no longer bounded by the divisors of 315, it runs the length of `b`'s own divisor set. -/
theorem cov_33705 : ∀ y : ℤ, (3 : ℤ) ≤ y → y ≤ 33684 →
    ∃ s ⊆ (33705 : ℕ).properDivisors, ∑ d ∈ s, (d : ℤ) = y := by
  intro y h3 hy
  obtain ⟨s, hs, hsum⟩ := coverage_33705 y h3 hy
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

/-- **The leaf's density premise at `b = 33705`, `L = 3`, `g >= 2`.** -/
theorem density_33705 {g : ℤ} (hg : (2 : ℤ) ≤ g) :
    ∀ k : ℤ, (3 : ℤ) ≤ k → k ≤ 33684 → k < 33687 →
      ∃ i : ℤ, (∃ s ⊆ (33705 : ℕ).properDivisors, ∑ d ∈ s, (d : ℤ) = i) ∧ k - g < i ∧ i ≤ k :=
  density_from_coverage hg cov_33705

/-- **The `ℤ` reading of the divisor sum** (abundant68): the tree states `hb2` over `ℤ`. -/
abbrev PZ (n : ℕ) : ℤ := ∑ d ∈ n.properDivisors, (d : ℤ)

theorem PZ_cast (n : ℕ) : PZ n = ((∑ d ∈ n.properDivisors, d : ℕ) : ℤ) := by
  rw [Nat.cast_sum]

theorem P_33705 : ∑ d ∈ (33705 : ℕ).properDivisors, d = 33687 := by native_decide

theorem PZ_33705 : PZ 33705 = (33687 : ℤ) := by
  rw [PZ_cast]
  exact_mod_cast P_33705

/-- **`hb2` at the branch's smallest leaf:** 33705 is deficient by 18, so `2 <= b - P` holds with room. -/
theorem hb2_33705 : (2 : ℤ) ≤ (33705 : ℤ) - PZ 33705 := by
  rw [PZ_33705]
  norm_num

/-- **The size price** c21-64 fixed for the tree's own closure plan (`160 <= P`) is paid 210 times over here. -/
theorem size_33705 : (160 : ℤ) ≤ PZ 33705 := by
  rw [PZ_33705]
  norm_num

/-- **EVERY PREMISE THIS LANE HAS PRICED IS TRUE AT `b = 33705`:** `hb2` (deficient by 18), coverage on the whole
window `[3, P - 3]`, density on that window at `g = 2`, and the size price `160 <= P`. The tree cannot exclude its own
smallest branch leaf on arithmetic; what is left there is the leaf's conclusion, not its hypotheses. -/
theorem leaf_33705_shape_holds :
    ((2 : ℤ) ≤ (33705 : ℤ) - PZ 33705) ∧
    (∀ y : ℤ, (3 : ℤ) ≤ y → y ≤ PZ 33705 - 3 →
      ∃ s ⊆ (33705 : ℕ).properDivisors, ∑ d ∈ s, (d : ℤ) = y) ∧
    (∀ k : ℤ, (3 : ℤ) ≤ k → k ≤ PZ 33705 - 3 → k < PZ 33705 →
      ∃ i : ℤ, (∃ s ⊆ (33705 : ℕ).properDivisors, ∑ d ∈ s, (d : ℤ) = i) ∧ k - 2 < i ∧ i ≤ k) ∧
    ((160 : ℤ) ≤ PZ 33705) := by
  refine ⟨hb2_33705, ?_, ?_, size_33705⟩
  · intro y h3 hy
    rw [PZ_33705] at hy
    exact cov_33705 y h3 (by omega)
  · intro k h3 hk hP
    rw [PZ_33705] at hk hP
    exact density_33705 (by norm_num : (2 : ℤ) ≤ 2) k h3 (by omega) (by omega)

/-- **Every element of the ladder set is 1 or at least 3.** (23 cases, computed.) -/
theorem S12_low : ∀ x ∈ S12, x = 1 ∨ (3 : ℕ) ≤ x := by native_decide

/-- **2 is not a subsum of the proper divisors of 33705.** The leaf is odd, so every divisor is odd, and a subsum equal
to 2 would be a sum of 1s, in a set that contains 1 exactly once. This is c21-61's `not_subsum_two` at the branch's
smallest leaf, and it is what caps the coverage window from below. -/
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

/-- **THE TOP IS EXACT.** `P - 2 = 33685` is not a subsum of the proper divisors of 33705, so no window `[3, P - 2]`
is covered. The ladder's `33684 = P - 3` is the largest coverage this `b` can ever be offered. -/
theorem gap_at_P2 : ¬ ∃ t ⊆ S12, ∑ d ∈ t, d = 33687 - 2 :=
  gap_from_two (by norm_num : (2 : ℕ) ≤ 33687) ladder_exhausted.2 no_subsum_two

/-- **THE WHOLE COVERAGE SHAPE AT THE BRANCH'S SMALLEST LEAF.** Coverage holds on `[3, P - 3]` and fails at `P - 2`,
so the leaf's window placement `L = 3` is exactly optimal at `b = 33705`. -/
theorem coverage_top_exact : CoveredOn S12 33684 ∧ ¬ ∃ t ⊆ S12, ∑ d ∈ t, d = 33687 - 2 :=
  ⟨coverage_33705, gap_at_P2⟩

end LaneCov69

#print axioms LaneCov69.coverage_33705
#print axioms LaneCov69.cov_33705
#print axioms LaneCov69.hb2_33705
#print axioms LaneCov69.leaf_33705_shape_holds
#print axioms LaneCov69.coverage_top_exact
#print axioms LaneCov69.no_subsum_two
