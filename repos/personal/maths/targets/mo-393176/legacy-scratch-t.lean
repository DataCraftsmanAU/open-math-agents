import Mathlib
example : Module.finrank ℂ (Fin 2 × Fin 2 → ℂ) < 5 := by simp
example : Module.finrank ℂ (Fin 2 × Fin 2 → ℂ) < 5 := by rw [Module.finrank_fintype_fun_eq_card]; decide
