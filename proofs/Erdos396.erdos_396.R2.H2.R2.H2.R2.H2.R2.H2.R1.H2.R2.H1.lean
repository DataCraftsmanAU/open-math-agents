import OMAReductions.R_Erdos396_erdos_396_R2_H2_R2_H2_R2_H2_R2_H2_R1_H2_R2
-- Adapted for Erdos396.erdos_396.R2.H2.R2.H2.R2.H2.R2.H2.R1.H2.R2.H1 from the merged proof proofs/Erdos396.erdos_396.R2.H2.R2.H2.R2.H2.R2.H2.R1.H2.R1.H1.lean (same hypothesis, Apache-2.0); credits below are kept.

-- Removing the remainder preserves the quotient, including the zero-divisor case.
theorem OMA.solution : OMA.R_Erdos396_erdos_396_R2_H2_R2_H2_R2_H2_R2_H2_R1_H2_R2.H1 := by
  intro n p i h
  subst i
  exact Nat.div_eq_sub_mod_div.symm
