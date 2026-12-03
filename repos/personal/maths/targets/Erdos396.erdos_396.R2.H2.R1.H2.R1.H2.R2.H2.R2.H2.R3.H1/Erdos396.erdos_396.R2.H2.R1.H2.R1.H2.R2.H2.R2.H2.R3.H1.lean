import OMAReductions.R_Erdos396_erdos_396_R2_H2_R1_H2_R1_H2_R2_H2_R2_H2_R3
import Mathlib
-- Adapted for Erdos396.erdos_396.R2.H2.R1.H2.R1.H2.R2.H2.R2.H2.R3.H1 from the merged proof proofs/Erdos396.erdos_396.R2.H2.R1.H2.R1.H2.R2.H2.R2.H2.R2.H1.lean (same hypothesis, Apache-2.0); credits below are kept.

-- Step Erdos396.erdos_396.R2.H2.R1.H2.R1.H2.R2.H2.R2.H2.R2.H1: hypothesis H1 of reduction Erdos396.erdos_396.R2.H2.R1.H2.R1.H2.R2.H2.R2.H2.R2
-- Credit: @weed1231
-- n - i = p (n / p) when n % p = i.

theorem OMA.solution : OMA.R_Erdos396_erdos_396_R2_H2_R1_H2_R1_H2_R2_H2_R2_H2_R3.H1 := by
  intro n p i h
  rcases Nat.eq_zero_or_pos p with hp | hp
  · subst hp
    simp
  · have h2 := Nat.mod_add_div n p
    have e : n - i = p * (n / p) := by omega
    rw [e, Nat.mul_div_cancel_left _ hp]
