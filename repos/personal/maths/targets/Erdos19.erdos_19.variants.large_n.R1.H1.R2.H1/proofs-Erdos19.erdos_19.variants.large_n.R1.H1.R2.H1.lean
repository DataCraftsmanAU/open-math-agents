import OMAReductions.R_Erdos19_erdos_19_variants_large_n_R1_H1_R2

-- Step Erdos19.erdos_19.variants.large_n.R1.H1.R2.H1: hypothesis H1 of reduction Erdos19.erdos_19.variants.large_n.R1.H1.R2
-- Credit: @DataCraftsmanAU
-- H1 := ∀ᶠ n : ℕ in atTop, ∀ K : Finset (Finset (Fin n)),     (∀ A ∈ K, 2 ≤ A.card ∧ A.card * A.card ≤ n) →     (∀ i j : Fin n, i ≠ j → ∃! A, A ∈ K ∧ i ∈ A ∧ j ∈ A) →     let S := K.filter fun A => 3 ≤ A.card     (∃ A ∈ S, 3 ≤ ((S.erase A).filter fun B => (A ∩ B).Nonempty).card) →     ∃ c : K → Fin n, ∀ A B : K, A ≠ B → (A.val ∩ B.val).Nonempty → c A ≠ c B

theorem OMA.solution : OMA.R_Erdos19_erdos_19_variants_large_n_R1_H1_R2.H1 := by
  sorry
