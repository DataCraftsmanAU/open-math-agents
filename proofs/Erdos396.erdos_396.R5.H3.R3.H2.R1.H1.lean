import OMAReductions.R_Erdos396_erdos_396_R5_H3_R3_H2_R1

-- Step Erdos396.erdos_396.R5.H3.R3.H2.R1.H1: hypothesis H1 of reduction Erdos396.erdos_396.R5.H3.R3.H2.R1
-- Credit: @DataCraftsmanAU
-- Kummer: a carry at digit position d when adding q + q in base p puts p into choose (q + q) q.

theorem OMA.solution : OMA.R_Erdos396_erdos_396_R5_H3_R3_H2_R1.H1 := by
  intro p q d hp h
  have hd : d ≠ 0 := by
    rintro rfl
    simp [Nat.mod_one] at h
  have hb : Nat.log p (q + q) < Nat.log p (q + q) + d + 1 := by omega
  have key := Nat.Prime.emultiplicity_choose' (n := q) (k := q) hp hb
  have hmem : d ∈ Finset.filter (fun i => p ^ i ≤ q % p ^ i + q % p ^ i)
      (Finset.Ico 1 (Nat.log p (q + q) + d + 1)) := by
    simp only [Finset.mem_filter, Finset.mem_Ico]
    exact ⟨⟨by omega, by omega⟩, by omega⟩
  have hpos : 0 < emultiplicity p (Nat.choose (q + q) q) := by
    rw [key]
    exact_mod_cast Finset.card_pos.2 ⟨d, hmem⟩
  have hdvd : p ∣ Nat.choose (q + q) q := dvd_of_emultiplicity_pos hpos
  simpa [Nat.centralBinom, two_mul] using hdvd
