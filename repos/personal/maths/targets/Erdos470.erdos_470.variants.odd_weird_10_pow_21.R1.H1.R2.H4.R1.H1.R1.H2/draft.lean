-- Banked structural layer for Erdos470.erdos_470.variants.odd_weird_10_pow_21.R1.H1.R2.H4.R1.H1.R1.H2
-- Leaf: n < 10^21, Odd n, Abundant n, every proper divisor deficient (primitive abundant),
-- 3 | n, primeFactors.card = 10, factorization 3 = 2 -> Pseudoperfect n.
-- OMAReductions is not importable on the probe lane, so hypotheses are named assumptions.
import Mathlib.NumberTheory.FactorisationProperties
import Mathlib.Data.Nat.PrimeFin
import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Algebra.Order.Field.Basic

namespace Banked
variable {n : ℕ}

/-- Odd rules 2 out, so every prime factor of `n` is at least 3. -/
theorem two_not_dvd (hodd : Odd n) : ¬ 2 ∣ n := by
  rcases hodd with ⟨k, rfl⟩
  rintro ⟨m, hm⟩
  omega

theorem three_in (h3 : 3 ∣ n) (hn : n ≠ 0) : 3 ∈ n.primeFactors :=
  Nat.mem_primeFactors.mpr ⟨Nat.prime_three, h3, hn⟩

/-- v₃ n = 2 is a two-sided handle: 9 | n and 27 does not. -/
theorem nine_dvd (hv : n.factorization 3 = 2) (hn : n ≠ 0) : 9 ∣ n := by
  show (3 : ℕ) ^ 2 ∣ n
  exact (Nat.prime_three.pow_dvd_iff_le_factorization hn).2 (by rw [hv])

theorem not_twentyseven_dvd (hv : n.factorization 3 = 2) (hn : n ≠ 0) : ¬ 27 ∣ n := by
  intro h
  rw [show (27 : ℕ) = 3 ^ 3 by decide] at h
  have hle := (Nat.prime_three.pow_dvd_iff_le_factorization hn).mp h
  rw [hv] at hle
  exact absurd hle (by decide)

/-- The primitive-abundant hypothesis applies to n / minFac: this is the sigma-window door. -/
theorem minFac_deficient (hprim : ∀ d ∈ n.properDivisors, Nat.Deficient d) (hn : 1 < n) :
    Nat.Deficient (n / n.minFac) :=
  hprim (n / n.minFac) <| Nat.mem_properDivisors.mpr
    ⟨Nat.div_dvd_of_dvd (Nat.minFac_dvd n),
      Nat.div_lt_self (by omega) ((Nat.minFac_prime (by omega)).one_lt)⟩

-- Measured at this pin: `lt_div_iff` / `div_lt_iff` do not exist and the unbundled
-- `lt_div_iff_mul_lt` / `div_lt_iff_lt_mul` do not apply to `Rat.instDiv`, so a sigma-window in
-- Q has to be built with div_eq_inv_mul + mul_lt_mul_of_pos_right, not with an iff lemma.

end Banked
