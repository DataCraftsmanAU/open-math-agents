import OMAStatements.S_mo_263127
import Mathlib

-- z^2 = t^2 with t real. Comparing imaginary parts gives z.re * z.im = 0; on the branch
-- z.re = 0 the real parts give -(z.im)^2 = (t.re)^2 >= 0, so z.im = 0 there too.
theorem OMA.solution : type_of% @OMA.S_mo_263127.main := by
  intro t z ht hz
  have h1 : z ^ 2 = t ^ 2 := sub_eq_zero.mp hz
  rw [pow_two, pow_two] at h1
  have hre := congrArg Complex.re h1
  have him := congrArg Complex.im h1
  simp only [Complex.mul_re, Complex.mul_im, ht, mul_zero, zero_mul, sub_zero, add_zero]
    at hre him
  have h4 : z.re * z.im = 0 := by
    rw [mul_comm z.im z.re] at him
    linarith
  obtain hr | hi := eq_zero_or_eq_zero_of_mul_eq_zero h4
  · have h6 : z.im * z.im = 0 := by
      rw [hr, zero_mul, zero_sub] at hre
      have h7 : 0 ≤ t.re * t.re := mul_self_nonneg _
      have h8 : 0 ≤ z.im * z.im := mul_self_nonneg _
      linarith
    rcases eq_zero_or_eq_zero_of_mul_eq_zero h6 with h | h
    · exact h
    · exact h
  · exact hi
