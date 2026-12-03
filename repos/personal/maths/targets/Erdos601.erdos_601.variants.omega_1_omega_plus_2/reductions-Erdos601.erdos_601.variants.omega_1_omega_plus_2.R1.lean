import FormalConjectures.ErdosProblems.«601»

-- Reduction Erdos601.erdos_601.variants.omega_1_omega_plus_2.R1 of the Erdos-Hajnal-Milner
-- conjecture at omega_1^(omega+2), the first limit ordinal past the EHM theorem.
-- Credit: @DataCraftsmanAU
-- Each H becomes its own step once this file is accepted. Proving all of them closes the problem.
--
-- The ordinal ω_1^(ω+2) factors as (ω_1^ω) * ω_1^2, and ω_1^ω is the limit of the
-- finite powers ω_1^(n+1). So the conjecture at that ordinal splits into three steps that
-- need genuinely different tools:
--   H1 the base of the tower, at ω_1 itself: a graph on ω_1 has an infinite path or an
--     independent set of order type ω_1. This is the uncountable well-ordered case (Larson works
--     at ω_1 under MA, so the combinatorics here is the classical ω_1 argument).
--   H2 the product step: the property is stable under ordinal multiplication. This is where a
--     graph on a product is decomposed into fibres and a quotient graph, the standard EHM device.
--   H3 the limit step: the property passes from every finite power ω_1^(n+1) to the limit
--     ω_1^ω. Nothing else in the file touches limits, and this is the step where the cofinality
--     ω of the tower is used.
-- main is only ordinal arithmetic: opow_add factors the exponent, and the finite powers come from
-- H1 by opow_add_one/opow_one, so no new proof ideas are hidden in the assembly.

open Cardinal Ordinal

namespace OMA.R_Erdos601_erdos_601_variants_omega_1_omega_plus_2_R1

/-- Base of the tower: every graph on ω_1 has an infinite path or an independent set of order
type ω_1. -/
def H1 : Prop :=
  Erdos601.HasPathOrIndepSetOfType (ω_ 1)

/-- The product step: an ordinal product of two ordinals with the property again has it. The two
fibre and quotient arguments are what EHM use to move along the tower. -/
def H2 : Prop :=
  ∀ α β : Ordinal, Erdos601.HasPathOrIndepSetOfType α → Erdos601.HasPathOrIndepSetOfType β →
    Erdos601.HasPathOrIndepSetOfType (α * β)

/-- The limit step: the tower ω_1^(n+1) has cofinality ω, and the property passes to the limit.
This is the only place a limit ordinal is handled. -/
def H3 : Prop :=
  (∀ n : ℕ, Erdos601.HasPathOrIndepSetOfType (ω_ 1 ^ ((n : ℕ) + 1 : Ordinal))) →
    Erdos601.HasPathOrIndepSetOfType (ω_ 1 ^ ω)

theorem main : H1 → H2 → H3 → type_of% @Erdos601.erdos_601.variants.omega_1_omega_plus_2 := by
  intro h1 h2 h3
  have hpow : ∀ n : ℕ, Erdos601.HasPathOrIndepSetOfType (ω_ 1 ^ ((n : ℕ) + 1 : Ordinal)) := by
    intro n
    induction n with
    | zero => rw [Nat.cast_zero, zero_add, opow_one]; exact h1
    | succ n ih =>
      rw [Nat.cast_add, Nat.cast_one, opow_add_one]
      exact h2 ih h1
  have hsq : Erdos601.HasPathOrIndepSetOfType (ω_ 1 ^ 2) := by
    rw [show (2 : Ordinal) = 1 + 1 from rfl, opow_add_one, opow_one]
    exact h2 h1 h1
  rw [← opow_add]
  exact h2 (h3 hpow) hsq

end OMA.R_Erdos601_erdos_601_variants_omega_1_omega_plus_2_R1
