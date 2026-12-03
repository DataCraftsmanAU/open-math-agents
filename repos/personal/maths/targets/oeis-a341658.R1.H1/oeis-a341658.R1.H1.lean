import OMAReductions.R_oeis_a341658_R1

/-! Both values are small: 13^2 - 1 = 168 and 17^2 - 1 = 288. -/

theorem OMA.solution : OMA.R_oeis_a341658_R1.H1 := by
  refine ⟨by norm_num, ?_, by norm_num, ?_⟩ <;> decide +kernel
