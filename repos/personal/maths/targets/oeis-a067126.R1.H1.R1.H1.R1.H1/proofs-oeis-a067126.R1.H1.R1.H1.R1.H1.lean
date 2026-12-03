import OMAReductions.R_oeis_a067126_R1_H1_R1_H1_R1

-- Step oeis-a067126.R1.H1.R1.H1.R1.H1: hypothesis H1 of reduction oeis-a067126.R1.H1.R1.H1.R1
-- Shorter proof: the prime is taken as q = p ^ 2 - d, and the eight offsets
-- d = 2, 6, 8, 12, 20, 68, 132, 150 cover every prime p in 5..1000.

set_option maxHeartbeats 0 in
theorem OMA.solution : OMA.R_oeis_a067126_R1_H1_R1_H1_R1.H1 := by
  intro p h0 _ _
  suffices ∃ d ∈ [2, 6, 8, 12, 20, 68, 132, 150],
      (p ^ 2 - d).Prime ∧ p * (p - 1) + 1 < p ^ 2 - d ∧ p ^ 2 - d < p ^ 2 by
    obtain ⟨d, -, h⟩ := this
    exact ⟨_, h⟩
  interval_cases p <;> first | (norm_num at h0; done) | norm_num
