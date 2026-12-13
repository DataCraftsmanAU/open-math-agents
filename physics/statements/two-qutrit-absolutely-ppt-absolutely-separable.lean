import Mathlib

/-!
Formal statement of the physics problem two-qutrit-absolutely-ppt-absolutely-separable:
Are absolutely PPT two-qutrit states absolutely separable?
https://lefttosolve.com/physics/p/two-qutrit-absolutely-ppt-absolutely-separable

A density matrix `ρ` on `ℂ^3 ⊗ ℂ^3` is *absolutely separable* if `U ρ U†` is separable for every
unitary `U` on `ℂ^9`, and *absolutely PPT* if `U ρ U†` has positive partial transpose for every
such `U`.  Both properties depend only on the spectrum `λ_1 ≥ … ≥ λ_9 ≥ 0` of `ρ`.  Hildebrand
(2007) showed that for `3 ⊗ 3`, `ρ` is absolutely PPT if and only if the two matrices

  M1(λ) = [[2λ_9, λ_8-λ_1, λ_6-λ_2], [λ_8-λ_1, 2λ_7, λ_5-λ_3], [λ_6-λ_2, λ_5-λ_3, 2λ_4]]
  M2(λ) = [[2λ_9, λ_8-λ_1, λ_7-λ_2], [λ_8-λ_1, 2λ_6, λ_5-λ_3], [λ_7-λ_2, λ_5-λ_3, 2λ_4]]

are positive semidefinite.  Every absolutely separable state is absolutely PPT.

The problem asks whether the converse holds: is every absolutely PPT state on `ℂ^3 ⊗ ℂ^3`
absolutely separable?  Equivalently, is there a spectrum satisfying the two conditions above and a
unitary `U` such that `U diag(λ) U†` is entangled?  This file states the universal implication;
the body of `main` stays `sorry` (people review the statement before any proof counts).
Written by @DataCraftsmanAU.
-/

namespace OMA.Physics.two_qutrit_absolutely_ppt_absolutely_separable

-- The two subsystems are qutrits: index type `Fin 3`.  The composite system is `Fin 3 × Fin 3`.
open Matrix
open scoped Kronecker ComplexOrder

/-- A density matrix: positive semidefinite with trace `1`. -/
def IsDensityMatrix {ι : Type*} [Fintype ι] [DecidableEq ι]
    (ρ : Matrix ι ι ℂ) : Prop :=
  ρ.PosSemidef ∧ ρ.trace = 1

/-- The partial transpose on the second factor: `(X ⊗ Y)^Γ = X ⊗ Yᵀ`. -/
def partialTranspose (ρ : Matrix (Fin 3 × Fin 3) (Fin 3 × Fin 3) ℂ) :
    Matrix (Fin 3 × Fin 3) (Fin 3 × Fin 3) ℂ :=
  fun i j => ρ (i.1, j.2) (j.1, i.2)

/-- A state is PPT if its partial transpose is positive semidefinite. -/
def IsPPT (ρ : Matrix (Fin 3 × Fin 3) (Fin 3 × Fin 3) ℂ) : Prop :=
  (partialTranspose ρ).PosSemidef

/-- A state is separable if it is a convex combination of products of density matrices. -/
def IsSeparable (ρ : Matrix (Fin 3 × Fin 3) (Fin 3 × Fin 3) ℂ) : Prop :=
  ∃ (r : ℕ) (p : Fin r → ℝ) (α : Fin r → Matrix (Fin 3) (Fin 3) ℂ)
      (β : Fin r → Matrix (Fin 3) (Fin 3) ℂ),
    (∀ i, 0 ≤ p i) ∧ ∑ i, p i = 1 ∧ (∀ i, IsDensityMatrix (α i)) ∧
      (∀ i, IsDensityMatrix (β i)) ∧ ρ = ∑ i, p i • (α i ⊗ₖ β i)

/-- A state is absolutely separable if every unitary conjugate is separable. -/
def IsAbsolutelySeparable (ρ : Matrix (Fin 3 × Fin 3) (Fin 3 × Fin 3) ℂ) : Prop :=
  ∀ U ∈ unitaryGroup (Fin 3 × Fin 3) ℂ, IsSeparable (U * ρ * star U)

/-- A state is absolutely PPT if every unitary conjugate is PPT. -/
def IsAbsolutelyPPT (ρ : Matrix (Fin 3 × Fin 3) (Fin 3 × Fin 3) ℂ) : Prop :=
  ∀ U ∈ unitaryGroup (Fin 3 × Fin 3) ℂ, IsPPT (U * ρ * star U)

/-- The problem's universal statement: on `ℂ^3 ⊗ ℂ^3`, every absolutely PPT state is absolutely
separable. -/
theorem main :
    ∀ ρ : Matrix (Fin 3 × Fin 3) (Fin 3 × Fin 3) ℂ,
      IsDensityMatrix ρ → IsAbsolutelyPPT ρ → IsAbsolutelySeparable ρ := by
  sorry

end OMA.Physics.two_qutrit_absolutely_ppt_absolutely_separable