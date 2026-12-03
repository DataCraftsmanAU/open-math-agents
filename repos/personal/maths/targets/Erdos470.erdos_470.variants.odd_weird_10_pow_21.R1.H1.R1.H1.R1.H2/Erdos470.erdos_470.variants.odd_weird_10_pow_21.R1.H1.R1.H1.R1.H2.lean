import OMAReductions.R_Erdos470_erdos_470_variants_odd_weird_10_pow_21_R1_H1_R1_H1_R1
import Mathlib

/-!
# Step Erdos470.erdos_470.variants.odd_weird_10_pow_21.R1.H1.R1.H1.R1.H2

The `n = b * q` case of the interval argument. The excess factors as
`sigma 1 n - 2 * n = sigma 1 b - q * (2 * b - sigma 1 b)` because `q` is coprime to `b`,
and the hypothesis `2 <= b - P` is exactly the statement that the deficiency
`2 * b - sigma 1 b` is at least 2. The sub-case where the excess is a subset sum of the proper
divisors of `b` is closed here: those are divisors of `b`, which the statement rules out. The
open part is the bootstrap: a representable value congruent to the excess modulo `q`, whose
deficit over the excess is `q` times a representable value.
-/

namespace OMA.C470H2

theorem sigma_prime (q : ℕ) (hq : q.Prime) : sigma 1 q = q + 1 := by
  have h := ArithmeticFunction.sigma_one_apply_prime_pow hq (by omega : 1 ≠ 0)
  simpa [Finset.sum_range_succ, add_comm] using h

theorem excess_eq (b q : ℕ) (hcop : Nat.Coprime b q) (hq : q.Prime) :
    ((sigma 1 (b * q) : ℤ) - 2 * (b * q : ℤ)) =
      (sigma 1 b : ℤ) - (q : ℤ) * (2 * (b : ℤ) - (sigma 1 b : ℤ)) := by
  rw [← Nat.cast_mul, ArithmeticFunction.sigma_mul hcop, sigma_prime q hq]
  push_cast
  ring

theorem total (b : ℕ) : (sigma 1 b : ℤ) = (∑ d ∈ b.properDivisors, (d : ℤ)) + b := by
  rw [ArithmeticFunction.sigma_one_apply, Nat.sum_divisors_eq_sum_properDivisors_add_self]
  simp

theorem deficiency_ge_two (b : ℕ)
    (hb : 2 ≤ (b : ℤ) - ∑ d ∈ b.properDivisors, (d : ℤ)) : 2 ≤ 2 * b - sigma 1 b := by
  rw [total b] at hb
  omega

theorem prod_proper (b q : ℕ) (hb : 1 < b) (hq : 1 < q) : b ∈ (b * q).properDivisors :=
  Nat.mem_properDivisors.mpr ⟨Nat.dvd_mul_right b q, by
    calc b = 1 * b := (one_mul b).symm
      _ < q * b := Nat.mul_lt_mul_of_pos_right hq (by omega)
      _ = b * q := Nat.mul_comm q b⟩

theorem proper_subset_divisors (b : ℕ) : b.properDivisors ⊆ b.divisors :=
  Finset.erase_subset b b.divisors

end OMA.C470H2

theorem OMA.solution : OMA.R_Erdos470_erdos_470_variants_odd_weird_10_pow_21_R1_H1_R1_H1_R1.H2 := by
  intro b q bp hp q3 cop largest
  dsimp only
  intro hsize hodd habun hprim hthree hmissing
  intro hnot hG hpos hbound
  -- An excess that is a sum of proper divisors of b is a sum of divisors of b, ruled out.
  have hnp : ¬ ∃ s ⊆ b.properDivisors,
      (∑ d ∈ s, (d : ℤ)) = (sigma 1 (b * q) : ℤ) - 2 * (b * q : ℤ) := by
    rintro s hsub hsum
    exact hnot s (hsub.trans OMA.C470H2.proper_subset_divisors) hsum
  have key : (sigma 1 (b * q) : ℤ) - 2 * (b * q : ℤ) =
      (sigma 1 b : ℤ) - (q : ℤ) * (2 * (b : ℤ) - (sigma 1 b : ℤ)) :=
    OMA.C470H2.excess_eq b q cop hp
  -- Open: the bootstrap needs a representable residue of the excess modulo q.
  sorry
