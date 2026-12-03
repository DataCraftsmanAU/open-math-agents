import OMAReductions.R_Erdos396_erdos_396_R1_H2_R2_H2_R1_H2_R2_H3_R2_H4_R3
import Mathlib
-- Adapted for Erdos396.erdos_396.R1.H2.R2.H2.R1.H2.R2.H3.R2.H4.R3.H3 from the merged proof proofs/Erdos396.erdos_396.R1.H2.R2.H2.R1.H2.R3.H3.R3.H4.R1.H3.lean (same hypothesis, Apache-2.0); credits below are kept.

theorem OMA.solution : OMA.R_Erdos396_erdos_396_R1_H2_R2_H2_R1_H2_R2_H3_R2_H4_R3.H3 := by
  intro p m _ hnd
  exact Nat.factorization_eq_zero_of_not_dvd hnd
