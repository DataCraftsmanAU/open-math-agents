import OMAReductions.R_Erdos1052_erdos_1052_R4_H1_R1_H3_R1_H2_R2

-- Step Erdos1052.erdos_1052.R4.H1.R1.H3.R1.H2.R2.H1: hypothesis H1 of reduction Erdos1052.erdos_1052.R4.H1.R1.H3.R1.H2.R2
-- Credit: @DataCraftsmanAU
-- From p | 1 + q^e we get q^e = -1 in ZMod p, so q^(2e) = 1 and the order divides 2e.

theorem OMA.solution : OMA.R_Erdos1052_erdos_1052_R4_H1_R1_H3_R1_H2_R2.H1 := by
  intro p q e _ hd
  have h0 : ((1 + q ^ e : ℕ) : ZMod p) = 0 := (ZMod.natCast_eq_zero_iff _ _).2 hd
  push_cast at h0
  have h1 : (q : ZMod p) ^ e = -1 := by linear_combination h0
  apply orderOf_dvd_of_pow_eq_one
  rw [pow_mul', h1]
  norm_num
