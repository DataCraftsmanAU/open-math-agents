import OMAStatements.S_oeis_a003679
import Mathlib

-- Reduction oeis-a003679.R3 of A003679: numbers that are not the sum of 3 pentagonal numbers.
-- Credit: @DataCraftsmanAU
-- Guy's conjecture splits into an analytic half (H1: every integer above 33066 is a sum of three
-- pentagonal numbers) and a finite half (H2: exactly 210 exceptions below 33067, and H3: 33066
-- itself is one of them). H2 and H3 are finite computations over the window k < 149; the window is
-- justified by lt_149 below. Proving all three closes the problem.
--
-- Cost of H2, for whoever takes it: a naive Finset.filter over 33067 values with a 149-cubed witness
-- search is around 10^11 kernel steps, which is out of reach. A BitVec 33067 encoding of the
-- pentagonal set, two rounds of 149 shift-ORs to build the pair and triple sum sets, and one
-- popcount brings it down to about 10^6 word operations. Verified counts: 149 pentagonals, 7881
-- pair sums, 32857 triple sums, 210 missing, largest missing 33066.

namespace OMA.R_oeis_a003679_R3

open OMA.S_oeis_a003679

/-- Analytic half: every integer above 33066 is a sum of three pentagonal numbers. -/
def H1 : Prop := ∀ n : ℕ, 33066 < n → ∃ a b c : ℕ, n = pent a + pent b + pent c

/-- Finite half, count: the exceptions below 33067 number exactly 210. -/
def H2 : Prop := ((Finset.range 33067).filter fun n => ¬ ∃ s ∈ (Finset.range 149).image pent, ∃ t ∈ (Finset.range 149).image pent, ∃ u ∈ (Finset.range 149).image pent, n = s + t + u).card = 210

/-- The largest term: 33066 itself is not a sum of three pentagonal numbers. -/
def H3 : Prop := ¬ ∃ s ∈ (Finset.range 149).image pent, ∃ t ∈ (Finset.range 149).image pent, ∃ u ∈ (Finset.range 149).image pent, 33066 = s + t + u

-- pent is monotone, and pent 148 = 32782 ≤ 33066 < 33227 = pent 149.
private theorem pent_mono : Monotone pent := by
  intro a b hab
  have h1 : 3 * a - 1 ≤ 3 * b - 1 := Nat.sub_le_sub_right (by omega : 3 * a ≤ 3 * b) 1
  exact Nat.div_le_div_right (Nat.mul_le_mul hab h1)

/-- So a pentagonal number in a triple sum of at most 33066 is pent k for k < 149: the window. -/
private theorem lt_149 {k : ℕ} (hk : pent k ≤ 33066) : k < 149 := by
  by_contra h
  have h2 : 33227 ≤ pent k := by
    have h3 := pent_mono (by omega : (149 : ℕ) ≤ k)
    rwa [show pent 149 = 33227 from by decide] at h3
  omega

private theorem mem_win {s : ℕ} : s ∈ (Finset.range 149).image pent ↔ ∃ k < 149, pent k = s := by
  simp [Finset.mem_image, Finset.mem_range]

/-- For n ≤ 33066 the sum over all of ℕ equals the sum over the finite window. -/
private theorem sum3_iff (n : ℕ) (hn : n ≤ 33066) :
    (∃ a b c : ℕ, n = pent a + pent b + pent c)
      ↔ (∃ s ∈ (Finset.range 149).image pent, ∃ t ∈ (Finset.range 149).image pent, ∃ u ∈ (Finset.range 149).image pent, n = s + t + u) := by
  constructor
  · rintro⟨a, b, c, rfl⟩
    have ha : pent a ≤ 33066 := by nlinarith
    have hb : pent b ≤ 33066 := by nlinarith
    have hc : pent c ≤ 33066 := by nlinarith
    exact ⟨pent a, mem_win.mpr ⟨a, lt_149 ha, rfl⟩,
      pent b, mem_win.mpr ⟨b, lt_149 hb, rfl⟩,
      pent c, mem_win.mpr ⟨c, lt_149 hc, rfl⟩, rfl⟩
  · rintro⟨s, hs, t, ht, u, hu, hEq⟩
    obtain ⟨a, _, ha⟩ := mem_win.mp hs
    obtain ⟨b, _, hb⟩ := mem_win.mp ht
    obtain ⟨c, _, hc⟩ := mem_win.mp hu
    exact ⟨a, b, c, by rw [ha, hb, hc]; exact hEq⟩

set_option maxRecDepth 8000 in
theorem main : H1 → H2 → H3 → type_of% @OMA.S_oeis_a003679.main := by
  intro h1 h2 h3
  set E := (Finset.range 33067).filter fun n => ¬ ∃ s ∈ (Finset.range 149).image pent, ∃ t ∈ (Finset.range 149).image pent, ∃ u ∈ (Finset.range 149).image pent, n = s + t + u with hE
  have key : NotSum3 = (E : Set ℕ) := by
    apply Set.ext
    intro n
    simp only [NotSum3, hE, Set.mem_ofPred_eq, Finset.mem_filter, Finset.mem_range, Finset.mem_coe]
    constructor
    · intro hn
      by_cases hb : n ≤ 33066
      · exact ⟨by omega, fun hex => hn ((sum3_iff n hb).mpr hex)⟩
      · exact absurd (h1 n (by omega)) hn
    · rintro⟨hlt, hn⟩
      have hb : n ≤ 33066 := by omega
      exact fun hex => hn ((sum3_iff n hb).mp hex)
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [key, Set.ncard_coe_finset]
    exact h2
  · rw [key]
    exact E.finite_toSet
  · rw [key, hE]
    refine Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega), h3⟩
  · intro n hn
    by_contra hgt
    exact hn (h1 n (by omega))

end OMA.R_oeis_a003679_R3
