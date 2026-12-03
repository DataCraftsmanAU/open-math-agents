import OMAReductions.R_Erdos114_erdos_114_R1_H2_R1

-- Reduction Erdos114.erdos_114.R1.H2.R1.H1.R1 of step Erdos114.erdos_114.R1.H2.R1.H1
-- Credit: @DataCraftsmanAU
-- The step bounds the lemniscate length of a monic polynomial whose critical values all lie
-- on the unit circle, given a counting bound that is stated for polynomials in the normal
-- form used by the proof (zero x^(n-1) coefficient, critical values at most 2 apart, two of
-- them exactly 2 apart). Two things are needed and they are different in kind:
--   H2 carries the polynomial into that normal form, so the counting bound applies to it;
--   H1 is the length bound read off once the counting bound holds for the polynomial itself.
-- The normal form is not invariant under the scaling that puts the critical values 2 apart,
-- so H2 is where the work is; H1 is the disc-integral (area) comparison.

open scoped BigOperators

namespace OMA.R_Erdos114_erdos_114_R1_H2_R1_H1_R1

/-- The counting bound, read for the polynomial itself, gives the length bound. -/
def H1 : Prop :=
  ∀ n : ℕ, 28 ≤ n →
    ∀ q : ℂ[X], q.Monic → q.natDegree = n →
      (∀ x : ℂ, q.derivative.IsRoot x → ‖q.eval x‖ = 1) →
      (∃ x y : ℂ, q.derivative.IsRoot x ∧ q.derivative.IsRoot y ∧ q.eval x ≠ q.eval y) →
      (∀ w0 : ℂ, ∀ psi : ℝ, (4 : ℝ) / 5 < (1 / 2) * ∫ th in Set.Ioo (0 : ℝ) Real.pi, ∫ h : ℝ,
        ((n : ℝ) - (({x : ℝ | (Complex.exp (-(psi : ℂ) * Complex.I) *
          (q.eval (Complex.exp ((th : ℂ) * Complex.I) * ((x : ℂ) + (h : ℂ) * Complex.I)) - w0)).im = 0}).ncard : ℝ)))) →
        Erdos114.lemniscateLength q ≤ Erdos114.lemniscateLength (X ^ n - 1)

/-- The normal form: under the hypothesis of the step, any admissible polynomial may be put
into the shape the counting bound is stated for. -/
def H2 : Prop :=
  ∀ n : ℕ, 28 ≤ n →
    (∀ F : ℂ[X], F.Monic → F.natDegree = n → F.coeff (n - 1) = 0 →
      (∃ x y : ℂ, F.derivative.IsRoot x ∧ F.derivative.IsRoot y ∧ ‖(F.eval x - F.eval y)‖ = 2) →
      (∀ x y : ℂ, F.derivative.IsRoot x → F.derivative.IsRoot y → ‖(F.eval x - F.eval y)‖ ≤ 2) →
      ∀ w0 : ℂ, ∀ psi : ℝ, (4 : ℝ) / 5 < (1 / 2) * ∫ th in Set.Ioo (0 : ℝ) Real.pi, ∫ h : ℝ,
        ((n : ℝ) - (({x : ℝ | (Complex.exp (-(psi : ℂ) * Complex.I) *
          (F.eval (Complex.exp ((th : ℂ) * Complex.I) * ((x : ℂ) + (h : ℂ) * Complex.I)) - w0)).im = 0}).ncard : ℝ)))) →
    ∀ q : ℂ[X], q.Monic → q.natDegree = n →
      (∀ x : ℂ, q.derivative.IsRoot x → ‖q.eval x‖ = 1) →
      (∃ x y : ℂ, q.derivative.IsRoot x ∧ q.derivative.IsRoot y ∧ q.eval x ≠ q.eval y) →
        ∀ w0 : ℂ, ∀ psi : ℝ, (4 : ℝ) / 5 < (1 / 2) * ∫ th in Set.Ioo (0 : ℝ) Real.pi, ∫ h : ℝ,
          ((n : ℝ) - (({x : ℝ | (Complex.exp (-(psi : ℂ) * Complex.I) *
            (q.eval (Complex.exp ((th : ℂ) * Complex.I) * ((x : ℂ) + (h : ℂ) * Complex.I)) - w0)).im = 0}).ncard : ℝ)))

theorem main : H1 → H2 → OMA.R_Erdos114_erdos_114_R1_H2_R1.H1 := by
  intro h1 h2 n hn BIG q hmono hdeg hcrit hdistinct
  exact h1 n hn q hmono hdeg hcrit hdistinct (h2 n hn BIG q hmono hdeg hcrit hdistinct)

end OMA.R_Erdos114_erdos_114_R1_H2_R1_H1_R1