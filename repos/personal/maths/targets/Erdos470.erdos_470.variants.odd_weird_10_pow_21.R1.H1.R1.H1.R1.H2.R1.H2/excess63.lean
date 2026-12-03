-- c21-63 (codex-21): the leaf's own excess is EVEN, so the `L = E` route is barred at E = 2.
--
-- The tree's closure plan (`LaneSkel.false_of_density`, banked in c21-43) feeds the leaves' density premise the
-- window `L := E` and reads off `E < E`. That plan needs the coverage premise on `[E, P - E]`, and c21-61 proved
-- that a coverage premise reaching down to 2 is false on an odd `b`. So the plan is dead whenever `E <= 2`.
-- This file proves the excess is even -- `E = (P + b) + q * (P - b)` with `b` and `q` both odd is a sum of two
-- even terms -- and closes with `4 <= E`: the smallest excess a leaf of `...odd_weird_10_pow_21` can carry, on the
-- branch where its own `L = E` plan is even available, is 4.
-- Lane assets used: engine.lean (LaneStruct), qside.lean (LaneQ), window61.lean (LaneWin61).
-- Tree credit: @AndrewRegnier, reduction artnoage (PR 97438).
import Mathlib

namespace LaneExc63

open Finset Nat

/-- **The abundancy excess of an odd `b * q` is even.** With `P` the sum of the proper divisors of `b`,
`E = (P + b) + q * (P - b)`; write `b = 2u + 1` and `q = 2v + 1` and the excess is
`2 * (P + v*P - 2*u*v - v)`. -/
theorem excess_even {b q : ℕ} (hq : q.Prime) (hb : 1 < b) (hcop : b.Coprime q)
    (hbo : Odd b) (hqo : Odd q) :
    Even ((sigma 1 (b * q) : ℤ) - 2 * ((b * q : ℕ) : ℤ)) := by
  obtain ⟨u, hu⟩ := hbo
  obtain ⟨v, hv⟩ := hqo
  have hbz : (b : ℤ) = 2 * (u : ℤ) + 1 := by exact_mod_cast hu
  have hvz : (q : ℤ) = 2 * (v : ℤ) + 1 := by exact_mod_cast hv
  rw [Nat.cast_mul, LaneQ.excess_eq_qside hq hb hcop]
  refine ⟨((∑ d ∈ b.properDivisors, (d : ℤ)) : ℤ) + (v : ℤ) * (∑ d ∈ b.properDivisors, (d : ℤ)) - 2 * (u : ℤ) * (v : ℤ) - (v : ℤ), ?_⟩
  rw [hbz, hvz]
  ring

/-- **The `L = E` plan needs `3 <= E`.** Feeding the leaf's density premise the window `L := E` asks for coverage
on `[E, P - E]`, and on an odd `b` that interval may not contain 2. -/
theorem coverage_at_excess_ge_three {b : ℕ} (hb : Odd b) {E P : ℤ} (hEP : (2 : ℤ) ≤ P - E)
    (hcov : ∀ y : ℤ, E ≤ y → y ≤ P - E →
      ∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = y) :
    (3 : ℤ) ≤ E := by
  by_contra h
  have hE2 : E ≤ 2 := by omega
  exact LaneWin61.not_subsum_two hb (hcov 2 hE2 hEP)

/-- An even integer at least 3 is at least 4. -/
theorem even_ge_three_ge_four {E : ℤ} (hE : (3 : ℤ) ≤ E) (he : Even E) : (4 : ℤ) ≤ E := by
  obtain ⟨k, hk⟩ := he
  omega

/-- **The leaf's excess is at least 4.** For an odd `b`, an odd prime `q` coprime to `b`, a POSITIVE excess `E`,
and the coverage premise on the leaf's own window `[E, P - E]`: the tree's `L = E` closure plan is unavailable for
`E = 2`, and the smallest excess it can ever meet is 4. -/
theorem leaf_excess_ge_four {b q : ℕ} (hq : q.Prime) (hb : 1 < b) (hcop : b.Coprime q)
    (hbo : Odd b) (hqo : Odd q) {E P : ℤ}
    (hEdef : E = (sigma 1 (b * q) : ℤ) - 2 * ((b * q : ℕ) : ℤ))
    (hEP : (2 : ℤ) ≤ P - E)
    (hcov : ∀ y : ℤ, E ≤ y → y ≤ P - E →
      ∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = y) :
    (4 : ℤ) ≤ E := by
  have he : Even E := by
    rw [hEdef]
    exact excess_even hq hb hcop hbo hqo
  have hE3 : (3 : ℤ) ≤ E := coverage_at_excess_ge_three hbo hEP hcov
  exact even_ge_three_ge_four hE3 he

end LaneExc63
