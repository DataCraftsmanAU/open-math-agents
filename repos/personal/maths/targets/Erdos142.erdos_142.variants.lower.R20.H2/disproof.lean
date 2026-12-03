import OMAReductions.R_Erdos142_erdos_142_variants_lower_R20

-- Step Erdos142.erdos_142.variants.lower.R20.H2: hypothesis H2 of reduction R20.
-- Credit: @DataCraftsmanAU
-- H2 is false. Lengthening a progression enlarges the family of sets free of one, so the
-- extremal function is monotone in the opposite direction: the merged
-- Erdos3.erdos_3.variants.gowers.R1.H2 and this tree's own R2.H1.R3.H2.R1.H2.R3 both state
-- 2 ≤ k → k ≤ k' → r k N ≤ r k' N. Counterexample: r 5 4 = 4 against r 3 4 = 3.

open Erdos142 Set

private lemma OMA.ap3_123 : IsAPOfLength (({1, 2, 3} : Finset ℕ) : Set ℕ) 3 := by
  refine ⟨1, 1, ?_, ?_⟩
  · rw [← ENat.card_coe_set_eq, Set.encard_coe_eq_coe_finsetCard]
    norm_cast
  · ext x
    simp only [Finset.mem_coe, Set.mem_setOf_eq]
    constructor
    · rintro (rfl | rfl | rfl)
      · exact ⟨0, by omega, by simp⟩
      · exact ⟨1, by omega, by simp [one_nsmul]⟩
      · exact ⟨2, by omega, by simp [two_nsmul]⟩
    · rintro ⟨n, hn, rfl⟩
      interval_cases n <;> simp [one_nsmul, two_nsmul, add_comm]

private lemma OMA.free5_1234 : ((Finset.Icc 1 4 : Finset ℕ) : Set ℕ).IsAPOfLengthFree 5 := by
  intro t ht hAP
  obtain ⟨_, _, hcard, _⟩ := hAP
  rw [← ENat.card_coe_set_eq] at hcard
  have hle : t.encard ≤ ((Finset.Icc 1 4 : Finset ℕ) : Set ℕ).encard := Set.encard_le_encard ht
  have hfour : ((Finset.Icc 1 4 : Finset ℕ) : Set ℕ).encard = 4 := by
    rw [Set.encard_coe_eq_coe_finsetCard]
    norm_cast
  have h54 : (5 : ℕ∞) ≤ 4 := by
    rw [← hcard]
    exact hle.trans hfour
  exact absurd h54 (by decide)

private lemma OMA.free3_124 : (({1, 2, 4} : Finset ℕ) : Set ℕ).IsAPOfLengthFree 3 := by
  intro t ht hAP
  obtain ⟨a, d, hcard, hset⟩ := hAP
  rw [← ENat.card_coe_set_eq] at hcard
  have hmem : a ∈ t := by
    rw [hset]
    exact ⟨0, by omega, by simp⟩
  have h1 : a + d ∈ t := by
    rw [hset]
    exact ⟨1, by omega, by simp [one_nsmul]⟩
  have h2 : a + 2 * d ∈ t := by
    rw [hset]
    exact ⟨2, by omega, by simp [two_nsmul, two_mul]⟩
  have ha : a = 1 \/ a = 2 \/ a = 4 := by
    have := ht hmem
    simpa using this
  have hd1 : 1 ≤ d := by
    by_contra hz
    have hd0 : d = 0 := by omega
    have hset0 : t = {a} := by
      rw [hset]
      ext x
      simp only [Set.mem_setOf_eq, Set.mem_singleton_iff, hd0, nsmul_eq_mul, mul_zero, add_zero]
      constructor
      · rintro ⟨_, _, rfl⟩
        rfl
      · intro hx
        exact ⟨0, by omega, hx.symm⟩
    rw [hset0, Set.encard_singleton] at hcard
    exact absurd hcard (by decide)
  have hb1 : a + d = 1 \/ a + d = 2 \/ a + d = 4 := by
    have := ht h1
    simpa using this
  have hb2 : a + 2 * d = 1 \/ a + 2 * d = 2 \/ a + 2 * d = 4 := by
    have := ht h2
    simpa using this
  rcases ha with rfl | rfl | rfl
  · omega
  · omega
  · omega

private lemma OMA.r54 : r 5 4 = 4 := by
  show Set.IsAPOfLengthFree.maxCard 5 4 = 4
  apply IsGreatest.csSup_eq
  refine ⟨⟨Finset.Icc 1 4, Subset.rfl, OMA.free5_1234, by decide⟩, ?_⟩
  rintro n ⟨S, hS, _, rfl⟩
  exact (S.card_mono hS).trans (by decide)

private lemma OMA.r34 : r 3 4 = 3 := by
  show Set.IsAPOfLengthFree.maxCard 3 4 = 3
  apply IsGreatest.csSup_eq
  refine ⟨⟨({1, 2, 4} : Finset ℕ), Finset.coe_subset.mpr (by decide), OMA.free3_124, by decide⟩, ?_⟩
  rintro n ⟨S, hS, hfree, rfl⟩
  have h4 : S.card ≤ 4 := (S.card_mono hS).trans (by decide)
  by_cases hcard4 : S.card = 4
  ▸ have heq : S = Finset.Icc 1 4 := Finset.eq_of_subset_of_card_le hS hcard4
    have hsub : (({1, 2, 3} : Finset ℕ) : Set ℕ) ⊆ (S : Set ℕ) :=
      heq ▸ Finset.coe_subset.mpr (by decide)
    exact absurd (hfree _ hsub OMA.ap3_123) (by decide)
  · omega

theorem OMA.disproof : ¬ (OMA.R_Erdos142_erdos_142_variants_lower_R20.H2) := by
  intro h
  have hle := h 5 (by omega) 4
  rw [OMA.r54, OMA.r34] at hle
  exact absurd hle (by decide)
