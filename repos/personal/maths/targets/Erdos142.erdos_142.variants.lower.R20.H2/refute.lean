import Mathlib
import FormalConjecturesForMathlib.Combinatorics.AP.Basic

namespace LaneR20

open Set Finset

/-- A progression of length `k` has `k` distinct points, so `[1, N]` is free of them when `N < k`. -/
theorem apfree_Icc {k N : ℕ} (hN : 1 ≤ N) (h : N < k) : (Set.Icc (1 : ℕ) N).IsAPOfLengthFree k := by
  intro t ht htap
  have hcard : ENat.card t = k := htap.card
  have hle : ENat.card t ≤ ENat.card (Set.Icc (1 : ℕ) N) := Set.encard_mono ht
  have hN : ENat.card (Set.Icc (1 : ℕ) N) = (N : ℕ∞) := by
    show (Set.Icc (1 : ℕ) N).encard = (N : ℕ∞)
    rw [Set.encard_Icc']
    exact_mod_cast (by omega : N - 1 + 1 = N)
  have hkn : (k : ℕ∞) ≤ (N : ℕ∞) := by
    rw [← hcard]
    exact hle.trans (le_of_eq hN)
  exact absurd (Nat.cast_le.mp hkn) (by omega)

/-- `{1, 2, 3}` is a progression of length `3`. -/
theorem ap3 : (({1, 2, 3} : Finset ℕ) : Set ℕ).IsAPOfLength 3 :=
  ⟨ ⟨ 1, 1 ⟩, ⟨ by decide, by
    ext x
    simp only [Finset.mem_insert, Finset.mem_singleton, Set.mem_setOf_eq, Nat.lt_three]
    omega ⟩ ⟩

/-- `r k N = N` when `N < k`: the whole interval is admissible. -/
theorem maxCard_eq_of_lt {k N : ℕ} (hN : 1 ≤ N) (h : N < k) :
    Set.IsAPOfLengthFree.maxCard k N = N := by
  have hfree := apfree_Icc hN h
  refine IsGreatest.csSup_eq ⟨ ⟨ Finset.Icc 1 N, Finset.Subset.refl _, hfree, ?_ ⟩, ?_ ⟩
  · simp
  · rintro n ⟨ S, hS, _, rfl ⟩
    exact S.card_mono hS |>.trans (by simpa using (show (Finset.Icc (1 : ℕ) N).card = N by simp))

/-- `r 3 N <= N - 1` for `3 <= N`: the interval itself is not 3-AP-free, so the top cardinal is unattainable. -/
theorem maxCard_three_le {N : ℕ} (hN : 3 ≤ N) : Set.IsAPOfLengthFree.maxCard 3 N <= N - 1 := by
  have hsub : ({1, 2, 3} : Finset ℕ) ⊆ Finset.Icc (1 : ℕ) N := by
    intro x hx
    simp only [Finset.mem_insert, Finset.mem_singleton] at hx
    rcases hx with rfl | rfl | rfl
    · exact Finset.mem_Icc.mpr ⟨ by omega, by omega ⟩
    · exact Finset.mem_Icc.mpr ⟨ by omega, by omega ⟩
    · exact Finset.mem_Icc.mpr ⟨ by omega, by omega ⟩
  have hIcc : ¬ (Finset.Icc (1 : ℕ) N : Set ℕ).IsAPOfLengthFree 3 := by
    intro hf
    have h := hf ({1, 2, 3} : Finset ℕ) (Finset.coe_subset.mpr hsub) ap3
    omega
  refine csSup_le ⟨ 1, ⟨ ({1} : Finset ℕ), ?_, ?_, rfl ⟩ ⟩ ?_
  · intro x hx
    simp only [Finset.mem_singleton] at hx
    subst hx
    exact Finset.mem_Icc.mpr ⟨ by omega, by omega ⟩
  · intro t ht htap
    have hc := htap.card
    have h1 : ENat.card t ≤ ENat.card ({1} : Set ℕ) := Set.encard_mono (by simpa using ht)
    have h3 : ({1} : Set ℕ).encard = (1 : ℕ∞) := Set.encard_singleton 1
    have key : ((3 : ℕ) : ℕ∞) ≤ ((1 : ℕ) : ℕ∞) := by
      rw [hc.symm]
      exact h1.trans (le_of_eq h3)
    exact absurd (WithTop.coe_le_coe.mp key) (by omega)
  · rintro b ⟨ S, hS, hfree, rfl ⟩
    by_contra hgt
    have hle : S.card <= N :=
      S.card_mono hS |>.trans (by simpa using (show (Finset.Icc (1 : ℕ) N).card = N by simp))
    have hcard : S.card = N := by omega
    have heq : S = Finset.Icc 1 N :=
      Finset.eq_of_subset_of_card_le hS (by rw [hcard, show (Finset.Icc (1 : ℕ) N).card = N by simp])
    exact absurd hfree (by rw [heq]; exact hIcc)

/-- **The refutation of `Erdos142.erdos_142.variants.lower.R20.H2`.** The hypothesis claims
"for all k, 4 <= k implies for all N, r k N <= r 3 N"; at k = 5, N = 4 it reads 4 <= 3. -/
theorem r20_H2_false :
    ¬ (∀ k : ℕ, 4 ≤ k → ∀ N : ℕ,
      Set.IsAPOfLengthFree.maxCard k N ≤ Set.IsAPOfLengthFree.maxCard 3 N) := by
  intro h
  have h1 := h 5 (by omega) 4
  have h2 := maxCard_three_le (N := 4) (by omega)
  rw [maxCard_eq_of_lt (by omega) (by omega)] at h1
  omega

end LaneR20
