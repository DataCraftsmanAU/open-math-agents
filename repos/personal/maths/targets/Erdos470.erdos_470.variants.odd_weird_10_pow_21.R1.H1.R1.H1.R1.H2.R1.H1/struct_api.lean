-- Lane assets for the Erdos470 gating branch (round c21-35, target R1.H1.R1.H1.R1.H2.R1.H1).
-- The leaf's `n` is `b * q` with `q` prime and `b.Coprime q`, so every leaf of the branch needs the
-- sigma factorisation and the divisor lifting. Tree credit: @AndrewRegnier.
import Mathlib

open ArithmeticFunction Finset

namespace LaneStruct

/-- `σ 1 q = q + 1` for a prime `q`. -/
theorem sigma_one_prime {q : ℕ} (hq : q.Prime) : sigma 1 q = q + 1 := by
  have h : sigma 1 q = sigma 1 (q ^ 1) := by rw [Nat.pow_one]
  rw [h, ArithmeticFunction.sigma_one_apply_prime_pow (i := 1) hq]
  simp [Finset.sum_range_succ, add_comm]

/-- **The sigma factorisation.** `σ 1 (b * q) = σ 1 b * (q + 1)` for `q` prime and coprime to `b`.
This is the door the whole branch opens through: the leaf's excess is linear in `q` once it is applied. -/
theorem sigma_mul_prime {b q : ℕ} (hq : q.Prime) (hcop : b.Coprime q) :
    sigma 1 (b * q) = sigma 1 b * (q + 1) := by
  have h1 : sigma 1 (b * q) = sigma 1 b * sigma 1 q :=
    (ArithmeticFunction.isMultiplicative_sigma (k := 1)).2 hcop
  rw [h1, sigma_one_prime hq]

/-- The excess of `b * q` in terms of the excess of `b`: writing `d = σ 1 b - 2 * b`, the excess of
`b * q` is `d * (1 + q) + 2 * b`. -/
theorem excess_mul_prime {b q : ℕ} (hq : q.Prime) (hcop : b.Coprime q) :
    ((sigma 1 (b * q) : ℤ) - 2 * (b * q : ℤ)) =
      ((sigma 1 b : ℤ) - 2 * (b : ℤ)) * (1 + q) + 2 * (b : ℤ) := by
  rw [sigma_mul_prime hq hcop]
  push_cast
  ring

/-- **Divisor lifting by `q`.** -/
theorem mem_divisors_mul_right {b q d : ℕ} (hq : q.Prime) (hd : d ∈ b.divisors) :
    d * q ∈ (b * q).divisors := by
  have hq1 : q ∈ q.divisors := Nat.mem_divisors.mpr ⟨ Nat.dvd_refl q, hq.ne_zero ⟩
  rw [Nat.divisors_mul]
  exact Finset.mem_mul.mpr ⟨ d, hd, q, hq1, rfl ⟩

/-- **Proper-divisor lifting by `q`.** A proper divisor of `b` times `q` is a proper divisor of `b * q`. -/
theorem mem_properDivisors_mul_right {b q d : ℕ} (hq : q.Prime) (_hb : 1 < b)
    (hd : d ∈ b.properDivisors) : d * q ∈ (b * q).properDivisors := by
  rcases Nat.mem_properDivisors.mp hd with ⟨ hdvd, hlt ⟩
  refine Nat.mem_properDivisors.mpr ⟨ ?_, ?_ ⟩
  . exact Nat.mul_dvd_mul_right hdvd q
  . have hq0 : 0 < q := Nat.Prime.pos hq
    nlinarith

/-- **The divisors of `b` itself lift into `b * q`** (the `q ^ 0` side of the product). -/
theorem mem_properDivisors_of_mem_properDivisors {b q d : ℕ} (hbq : 1 < q) (hb : 1 < b)
    (hd : d ∈ b.properDivisors) : d ∈ (b * q).properDivisors := by
  rcases Nat.mem_properDivisors.mp hd with ⟨ hdvd, hlt ⟩
  refine Nat.mem_properDivisors.mpr ⟨ ?_, ?_ ⟩
  . exact Nat.dvd_trans hdvd (Nat.dvd_mul_right b q)
  . have : (b : ℕ) < b * q := by nlinarith
    omega

end LaneStruct
