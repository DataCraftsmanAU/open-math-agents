import OMAReductions.R_oeis_a064097_R2

open Real

-- Scratch: the composite step, stated as a plain lemma so it can be compiled before R2 is merged.
theorem composite_step (a : ℕ → ℕ) (hm : ∀ n m : ℕ, 1 < n → 1 < m → a (n * m) = a n + a m)
    (u v : ℕ) (hu : 1 < u) (hv : 1 < v) (h1 : (a u : ℝ) < 5 / 2 * log u)
    (h2 : (a v : ℝ) < 5 / 2 * log v) : (a (u * v) : ℝ) < 5 / 2 * log (u * v) := by
  rw [hm u v hu hv]
  have hmul : ((u * v : ℕ) : ℝ) = (u : ℝ) * (v : ℝ) := by norm_cast
  rw [hmul, Real.log_mul (by positivity) (by positivity), mul_add]
  linarith

#check @composite_step