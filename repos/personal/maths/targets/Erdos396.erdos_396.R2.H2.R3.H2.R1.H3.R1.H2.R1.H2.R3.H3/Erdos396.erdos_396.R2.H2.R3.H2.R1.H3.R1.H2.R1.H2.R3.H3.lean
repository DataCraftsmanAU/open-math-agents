import OMAReductions.R_Erdos396_erdos_396_R2_H2_R3_H2_R1_H3_R1_H2_R1_H2_R3
import Mathlib
-- Adapted for Erdos396.erdos_396.R2.H2.R3.H2.R1.H3.R1.H2.R1.H2.R3.H3 from the merged proof proofs/Erdos396.erdos_396.R2.H2.R1.H2.R2.H3.R3.H3.R1.H1.lean (same hypothesis, Apache-2.0); credits below are kept.

-- Step Erdos396.erdos_396.R2.H2.R1.H2.R2.H3.R3.H3.R1.H1: hypothesis H1 of reduction Erdos396.erdos_396.R2.H2.R1.H2.R2.H3.R3.H3.R1
-- Credit: @weed1231
-- Write n - i = p c, so n = p c + i with i < p, and take the residue modulo p.

theorem OMA.solution : OMA.R_Erdos396_erdos_396_R2_H2_R3_H2_R1_H3_R1_H2_R1_H2_R3.H3 := by
  intro n p i hip hin hdvd
  obtain ⟨c, hc⟩ := hdvd
  have hn : n = p * c + i := by omega
  rw [hn, Nat.mul_add_mod, Nat.mod_eq_of_lt hip]
