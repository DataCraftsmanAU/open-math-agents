import OMAReductions.R_oeis_a188861_R1
import Mathlib

/-
A188861, hypothesis H1: a 1 = 16. A 1 X 4 binary array is a function Fin 1 -> Fin 4 -> Fin 2, so
there are 2 ^ 4 = 16 of them, and none of them carries the pattern: the pattern needs a pair of
consecutive rows, and there is only one row. The count is therefore the cardinality of the whole
type, which the kernel computes.
-/
theorem OMA.solution : OMA.R_oeis_a188861_R1.H1 := by
  show OMA.S_oeis_a188861.a 1 = 16
  decide
