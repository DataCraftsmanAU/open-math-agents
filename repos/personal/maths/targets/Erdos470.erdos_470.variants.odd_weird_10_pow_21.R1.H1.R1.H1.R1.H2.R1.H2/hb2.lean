-- c21-44 (codex-21): the cheapest of the four obligations in `skeleton.lean` (round c21-43).
--
-- The leaf `Erdos470...R1.H1.R1.H1.R1.H2.R1.H2` needs `hb2 : 2 <= (b : Z) - sum (b.properDivisors)`. The leaf
-- carries `b.factorization 3 = 2 || (b.factorization 3 <= 1 && ~ 5 | b)`, `Odd n`, `3 | n`, `q.Prime`,
-- `3 <= q`, `b.Coprime q`, `forall p in b.primeFactors, p < q`, `n = b * q`, and `Deficient d` for every
-- proper divisor of `n`. So `b` is odd, `1 < b`, and deficient, and `hb2` says exactly: the deficiency of `b`
-- is not one, i.e. `b` is not an odd almost-perfect number (`sigma 1 b = 2 * b - 1`).
--
-- This file banks the two decidable facts that gate it, plus the branch that is empty for free.
--   1. the branch `3` does not divide `b` has no data at all (`b = 1` against `1 < b`),
--   2. `sigma 1 9 = 13`, so `13 | sigma 1 (9 * m)` whenever `3` does not divide `m`,
--   3. 8 is not a quadratic residue mod 13 (the residue table, by `decide`).
-- Those three are the whole mod-13 refutation of deficiency one in the `b.factorization 3 = 2` branch:
-- deficiency one makes `b` an odd square, `b = 9 * m` with `m` a square, `13 | 2 * b - 1 = 18 * m - 1`, so
-- `m = 8` in `ZMod 13`, and 8 is not a square there.
import Mathlib

namespace LaneHb2

open Finset Nat ArithmeticFunction

/-- Thirteen cases: 8 is not a square mod 13. -/
theorem sq_not_eight : ∀ y : ZMod 13, y * y ≠ 8 := by decide

/-- 8 is not a square mod 13, in the form the `hb2` refutation consumes. -/
theorem eight_not_sq : ¬ ∃ y : ZMod 13, y * y = 8 := fun ⟨y, hy⟩ => sq_not_eight y hy

/-- `sigma 1 9 = 13`. -/
theorem sigma_nine : sigma 1 9 = 13 := by native_decide

/-- 13 divides `sigma 1 (9 * m)` as soon as 3 does not divide `m`. -/
theorem thirteen_dvd_sigma {m : ℕ} (hm : ¬ 3 ∣ m) : 13 ∣ sigma 1 (9 * m) := by
  have h3 : Nat.Prime 3 := Nat.prime_three
  have hcop3 : Nat.Coprime 3 m := (Nat.Prime.coprime_iff_not_dvd h3).mpr hm
  have hcop : Nat.Coprime 9 m := by simpa using Nat.Coprime.pow_left 2 hcop3
  have hmul : sigma 1 (9 * m) = sigma 1 9 * sigma 1 m :=
    (ArithmeticFunction.isMultiplicative_sigma (k := 1)).2 hcop
  rw [hmul, sigma_nine]
  exact dvd_mul_right 13 (sigma 1 m)

/-- The leaf branch with `3` not dividing `b` is empty. `3 | n = b * q` and `3` is prime force `q = 3`; then
every prime factor of `b` is below 3, and `b > 1` has one, so `2 | b`, against `Odd b`. -/
theorem branch_three_not_dvd_b {b q : ℕ} (hb : 1 < b) (hq : q.Prime) (_h3q : 3 ≤ q)
    (hp : ∀ p ∈ b.primeFactors, p < q) (h3n : 3 ∣ b * q) (h3b : ¬ 3 ∣ b)
    (hodd : Odd b) : False := by
  have hd3 : 3 ∣ q := ((Nat.Prime.dvd_mul Nat.prime_three).mp h3n).resolve_left h3b
  have hq3 : q = 3 := ((Nat.Prime.eq_one_or_self_of_dvd hq 3 hd3).resolve_left (by omega)).symm
  obtain ⟨ p, hpprime, hpdvd ⟩ := Nat.exists_prime_and_dvd (by omega : b ≠ 1)
  have hlt : p < q := hp p (Nat.mem_primeFactors.mpr ⟨ hpprime, hpdvd, by omega ⟩)
  rw [hq3] at hlt
  have hp2 : p = 2 := by
    have h2 := Nat.Prime.two_le hpprime
    omega
  rw [hp2] at hpdvd
  have hodd1 : b % 2 = 1 := Nat.odd_iff.mp hodd
  omega

end LaneHb2
