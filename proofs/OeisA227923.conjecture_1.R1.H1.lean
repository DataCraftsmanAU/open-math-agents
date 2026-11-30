import OMAReductions.R_OeisA227923_conjecture_1_R1

-- Step OeisA227923.conjecture_1.R1.H1: hypothesis H1 of reduction OeisA227923.conjecture_1.R1
-- Credit: @dogaozden (first proof); shorter proof: one admissible x makes the count positive,
-- and twenty witnesses cover every n in 2..300.

set_option maxHeartbeats 0 in
theorem OMA.solution : OMA.R_OeisA227923_conjecture_1_R1.H1 := by
  intro n _ _
  suffices ∃ x ∈ [1, 2, 5, 9, 15, 19, 22, 30, 39, 40, 49, 60, 74, 85, 99, 110, 120, 124, 135, 175],
      1 ≤ x ∧ x < n ∧ (6 * x - 1).Prime ∧ (12 * x - 1).Prime ∧ (6 * (n - x) - 1).Prime ∧
      (6 * (n - x) + 1).Prime by
    obtain ⟨x, -, a, b, h⟩ := this
    exact Finset.card_pos.2 ⟨x, Finset.mem_filter.2 ⟨Finset.mem_Ico.2 ⟨a, b⟩, h⟩⟩
  interval_cases n <;> norm_num
