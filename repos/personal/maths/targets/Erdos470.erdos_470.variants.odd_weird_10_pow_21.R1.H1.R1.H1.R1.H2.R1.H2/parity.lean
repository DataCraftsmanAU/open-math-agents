-- c21-47 (codex-21): the parity bridge that the `hb2` obligation of the Erdos470 odd-weird leaves needs.
--
-- The leaf `Erdos470.erdos_470.variants.odd_weird_10_pow_21.R1.H1.R1.H1.R1.H2.R1.H2` owes `hb2`, the
-- statement that `b` is not an almost-perfect number: `2 <= (b : Z) - sum (b.properDivisors)`. The mod-13
-- refutation banked in `hb2.lean` (round c21-44) consumes the classical step "deficiency one makes an odd
-- `b` a square", and that step needs the parity facts proved here: an odd number has a divisor sum
-- congruent modulo two to its divisor COUNT, so an odd divisor sum forces an odd divisor count. Mathlib at
-- this pin has no `odd_sigma` / `odd_divisors_card` API (measured 2026-12-03 by a grep over the pinned
-- Mathlib tree), so the bridge is built over `Nat.divisors` sums only, and no `ArithmeticFunction.sigma`
-- appears: what `sigma 1` means at this pin is a separate question, recorded in the target note.
--
-- The last layer of the bridge is named at the foot of this file, with the pin facts that round needs.
import Mathlib

namespace LaneParity

open Finset Nat

/-- Every divisor of an odd number is odd, so the sum of the divisors of `b` is congruent modulo two to
the NUMBER of divisors of `b`. -/
theorem sum_id_mod2 {b : ℕ} (hob : Odd b) :
    (b.divisors).sum id ≡ b.divisors.card [MOD 2] := by
  have hsum : (b.divisors).sum (fun _ => (1 : ℕ)) = b.divisors.card :=
    (Finset.card_eq_sum_ones _).symm
  have hcongr : (b.divisors).sum id ≡ (b.divisors).sum (fun _ => (1 : ℕ)) [MOD 2] := by
    refine Nat.ModEq.sum (s := b.divisors) ?_
    intro d hd
    have hdvd : d ∣ b := (Nat.mem_divisors.mp hd).1
    have hd1 : d % 2 = 1 := by
      by_contra h
      have hlt : d % 2 < 2 := Nat.mod_lt d (by omega : 0 < 2)
      have hd0 : d % 2 = 0 := by omega
      have he : (2 : ℕ) ∣ d := Nat.dvd_of_mod_eq_zero hd0
      have hb2 : (2 : ℕ) ∣ b := Nat.dvd_trans he hdvd
      obtain ⟨ k, rfl ⟩ := hob
      omega
    unfold Nat.ModEq
    show d % 2 = (1 : ℕ) % 2
    rw [hd1, Nat.mod_eq_of_lt (by omega : 1 < 2)]
  have hcard : (b.divisors).sum (fun _ => (1 : ℕ)) ≡ b.divisors.card [MOD 2] := by
    rw [hsum]
    exact Nat.ModEq.refl _
  exact Nat.ModEq.trans hcongr hcard

/-- An odd number with an odd divisor sum has an odd NUMBER of divisors. -/
theorem sigma_odd_imp_card_odd {b : ℕ} (hob : Odd b) (hs : Odd ((b.divisors).sum id)) :
    Odd b.divisors.card := by
  have h := sum_id_mod2 hob
  unfold Nat.ModEq at h
  have hb1 := Nat.odd_iff.mp hs
  have hc : b.divisors.card % 2 = 1 := by omega
  exact Nat.odd_iff.mpr hc

/-- The bridge from the leaf's own shape of deficiency to divisor parity: proper divisors summing to
`b - 1` give the odd divisor sum `2 * b - 1`. -/
theorem deficient_one_sigma_odd {b : ℕ} (hob : Odd b) (hb : 1 < b)
    (h : (b.properDivisors).sum id = b - 1) : Odd ((b.divisors).sum id) := by
  have h1 : (b.divisors).sum id = (b.properDivisors).sum id + b :=
    Nat.sum_divisors_eq_sum_properDivisors_add_self
  rw [h1, h]
  have hb1 : b % 2 = 1 := Nat.odd_iff.mp hob
  refine Nat.odd_iff.mpr ?_
  omega

/-- The last layer of the `hb2` bridge, named for the round that writes it:
`Odd b.divisors.card → ∃ r : ℕ, b = r * r`, for `b != 0`, by the involution `Prod.swap` on
`Nat.divisorsAntidiagonal` (fixed points `(r, r)`). Pin facts for that round, all measured on the pinned
tree today: `Nat.mem_divisorsAntidiagonal {x} : x \in divisorsAntidiagonal n <-> x.fst * x.snd = n \and
n != 0` (the nonzero conjunct is part of the statement, so `b != 0` is needed), `Nat.divisorsAntidiagonal`
is defined by `Icc 1 n`.filterMap, `Nat.card_divisors` and `card_divisors_mul` exist, and
`isSquare_iff_exists_mul_self` / `IsSquare.exists_mul_self` are the two forms of the goal. Composing that
with `deficient_one_sigma_odd` and `sigma_odd_imp_card_odd` is the `hb2` refutation of deficiency one in
the `b.factorization 3 = 2` branch. -/
theorem card_odd_imp_square_note : True := trivial

end LaneParity
