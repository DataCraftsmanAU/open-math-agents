import OMAReductions.R_Erdos142_erdos_142_variants_lower_R1_H2_R1_H1_R1_H2_R3_H2_R1_H2_R2
import Mathlib

/-!
# Proof of `Erdos142.erdos_142.variants.lower.R1.H2.R1.H1.R1.H2.R3.H2.R1.H2.R2.H1`

The natural part below a nonnegative real is its floor: `Nat.le_floor_iff` is this statement with the two
sides exchanged, so the proof is its `Iff.symm`.
-/

theorem OMA.solution : OMA.R_Erdos142_erdos_142_variants_lower_R1_H2_R1_H1_R1_H2_R3_H2_R1_H2_R2.H1 := fun _n x hx => Iff.symm (Nat.le_floor_iff hx)
