import OMAReductions.R_oeis_a258173_R1
import Mathlib

/-
A258173, hypothesis H1: a 0 = 1. `a n` is `walk n 0 false`, and `walk` is a well-founded
recursion on 2 * u + h whose first equation is `walk 0 0 _ = 1`. That equation is a simp lemma
rather than a definitional unfolding, so `rfl` cannot see it and `simp` can.
-/
theorem OMA.solution : OMA.R_oeis_a258173_R1.H1 := by
  show OMA.S_oeis_a258173.a 0 = 1
  simp [OMA.S_oeis_a258173.a, OMA.S_oeis_a258173.walk]
