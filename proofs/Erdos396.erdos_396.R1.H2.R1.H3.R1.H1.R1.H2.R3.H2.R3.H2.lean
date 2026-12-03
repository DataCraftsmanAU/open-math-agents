import OMAReductions.R_Erdos396_erdos_396_R1_H2_R1_H3_R1_H1_R1_H2_R3_H2_R3
import Mathlib
-- Adapted for Erdos396.erdos_396.R1.H2.R1.H3.R1.H1.R1.H2.R3.H2.R3.H2 from the merged proof proofs/Erdos396.erdos_396.R1.H2.R2.H2.R1.H2.R3.H3.R3.H4.R1.H3.lean (same hypothesis, Apache-2.0); credits below are kept.

theorem OMA.solution : OMA.R_Erdos396_erdos_396_R1_H2_R1_H3_R1_H1_R1_H2_R3_H2_R3.H2 := by
  intro p m _ hnd
  exact Nat.factorization_eq_zero_of_not_dvd hnd
