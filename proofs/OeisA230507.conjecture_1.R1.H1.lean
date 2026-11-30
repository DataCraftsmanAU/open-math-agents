import OMAReductions.R_OeisA230507_conjecture_1_R1

-- Step OeisA230507.conjecture_1.R1.H1: hypothesis H1 of reduction OeisA230507.conjecture_1.R1
-- Credit: @dogaozden (first proof); shorter proof: z = n - x - y is forced, and 24 pairs (x, y)
-- cover every n in 3..200.

set_option maxHeartbeats 0 in
theorem OMA.solution : OMA.R_OeisA230507_conjecture_1_R1.H1 := by
  intro n _ _
  suffices ∃ p ∈ [(1, 1), (1, 2), (1, 5), (1, 20), (1, 29), (2, 2), (2, 6), (2, 9), (2, 11), (5, 5),
      (5, 9), (5, 11), (5, 20), (6, 6), (9, 20), (9, 30), (11, 21), (20, 20), (20, 29), (21, 21),
      (21, 26), (21, 29), (21, 30), (29, 29)], 1 ≤ p.1 ∧ p.1 ≤ n / 3 ∧ p.1 ≤ p.2 ∧
      p.2 ≤ (n - p.1) / 2 ∧ ((2 * p.1 + 1).Prime ∧ (2 * p.1 ^ 3 + 1).Prime ∧ (2 * p.2 + 1).Prime ∧
      (2 * p.2 ^ 3 + 1).Prime ∧ (2 * (n - p.1 - p.2) + 1).Prime ∧
      (2 * (n - p.1 - p.2) ^ 3 + 1).Prime) by
    obtain ⟨⟨x, y⟩, -, a, b, c, d, h⟩ := this
    dsimp only at *
    exact Finset.sum_pos' (fun _ _ => Nat.zero_le _) ⟨x, Finset.mem_Icc.2 ⟨a, b⟩,
      Finset.sum_pos' (fun _ _ => Nat.zero_le _) ⟨y, Finset.mem_Icc.2 ⟨c, d⟩, by simp [h]⟩⟩
  interval_cases n <;> norm_num
