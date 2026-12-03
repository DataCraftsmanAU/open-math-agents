import OMAReductions.R_Erdos101_erdos_101_R1_H1_R2_H2_R1_H2_R3_H3_R1

-- Step Erdos101.erdos_101.R1.H1.R2.H2.R1.H2.R3.H3.R1.H3: hypothesis H3 of reduction Erdos101.erdos_101.R1.H1.R2.H2.R1.H2.R3.H3.R1
-- Credit: @DataCraftsmanAU
-- A set on a diagonal line lies on the line through any of its points in one fixed direction.

open EuclideanGeometry

theorem OMA.solution : OMA.R_Erdos101_erdos_101_R1_H1_R2_H2_R1_H2_R3_H3_R1.H3 := by
  intro c S h
  rcases S.eq_empty_or_nonempty with rfl | ⟨q, hq⟩
  · exact collinear_empty ℝ _
  · rw [collinear_iff_of_mem hq]
    refine ⟨EuclideanSpace.single 0 1 + EuclideanSpace.single 1 1, fun p hp => ⟨p 0 - q 0, ?_⟩⟩
    have hp' := h p hp
    have hq' := h q hq
    ext i
    fin_cases i <;> simp <;> linarith
