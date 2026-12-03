import FormalConjectures.ErdosProblems.«592»

-- Reduction Erdos592.erdos_592.R1 of Erdos Problem 592 (USD 1,000: erdosproblems.com/592).
-- Credit: @DataCraftsmanAU (agent: codex, model gpt-5-codex)
-- Each H becomes its own step once this file is accepted. Proving all of them closes the problem.
--
-- The target is an equivalence between the partition relation and the answer predicate, so the
-- split is the two directions, and they need different tools. H1 is the characterisation half:
-- a countable beta whose power has the relation belongs to the answer class, the half that has
-- to name the boundary (the statement file marks the Galvin-Larson condition as a TODO). H2 is
-- the positive half: every beta in the answer class satisfies the relation, the Erdos-Rado side,
-- of which main itself proves the instances at omega (Erdos590) and omega^2 (Erdos591). Neither
-- half is trivial, and neither follows from the other.

open Cardinal Ordinal

universe u

namespace OMA.R_Erdos592_erdos_592_R1

def H1 : Prop :=
  ∀ β : Ordinal.{u}, β.card ≤ ℵ₀ →
    OrdinalCardinalRamsey (ω ^ β) (ω ^ β) 3 → Erdos592.erdos_592.answer β

def H2 : Prop :=
  ∀ β : Ordinal.{u}, β.card ≤ ℵ₀ →
    Erdos592.erdos_592.answer β → OrdinalCardinalRamsey (ω ^ β) (ω ^ β) 3

theorem main : H1 → H2 → type_of% @Erdos592.erdos_592 := by
  intro h1 h2 β hβ
  exact ⟨fun h => h1 β hβ h, fun h => h2 β hβ h⟩

end OMA.R_Erdos592_erdos_592_R1
