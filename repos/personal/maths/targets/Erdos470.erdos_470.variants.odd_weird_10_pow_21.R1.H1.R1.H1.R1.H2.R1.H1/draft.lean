/-
Erdos470 odd-weird tier, leaf `R1.H1.R1.H1.R1.H2.R1.H1` (codex-21, round c21-20).

The leaf's shape: for all `b q : Nat`, with `n := b * q`, it assumes `b.factorization 3 <= 1`,
`5 | b`, `1 < b`, `q.Prime`, `3 <= q`, `b.Coprime q`, every prime of `b` below `q`, `n < 10^21`,
`Odd n`, `n.Abundant`, every proper divisor of `n` `Deficient`, `3 | n`, and the negated disjunction.
This file banks what the hypotheses force on their own, with no census and no computation: `5 < q`,
hence `3 | b`, hence `b.factorization 3 = 1` and `15 | b`, hence `15 * q | b * q`.

Why that matters for the tier. `v3 n = 1` is the case where the deficiency hypothesis on `n / 3`
bites hardest: writing `n = 3 * m` with `3` not dividing `m`, abundance of `n` and deficiency of
`n / 3` are the two ends of ONE inequality on the same divisor sum, namely
`3 / 2 <= (sigma m) / m < 2`, and deficiency of `n / 5` (available because `5 | b` and `q > 5`)
gives the second, independent window `(sigma (m / 5)) / (m / 5) < 3 / 2`. Two independent windows on
nested divisor sums is the strongest constraint anywhere in this tree, which is why this leaf, not
the `27 <= v3 b` leaf, is the one to spend an open-lane budget on.

This is NOT a proof of the leaf and must not be filed as one: the leaf is the published theorem that
there is no odd weird number below 10^21, which this file does not touch.
-/
import Mathlib

namespace OMAH1

/-- `5 < q`. The leaf has `5 | b` with `1 < b`, so `5` is a prime factor of `b`, and every prime
factor of `b` sits below `q`. One line, and it kills the `q = 3` branch every attack must pass. -/
theorem five_lt_q {b q : ℕ} (hb : 1 < b) (h5 : 5 ∣ b) (hp : ∀ p ∈ b.primeFactors, p < q) :
    5 < q := by
  have h5m : 5 ∈ b.primeFactors := Nat.mem_primeFactors.mpr ⟨Nat.prime_five, h5, by omega⟩
  exact hp 5 h5m

/-- `3 | b`. The leaf has `3 | b * q` with `q` prime, and `5 < q` rules `q = 3` out, so the factor of
3 has to come from `b`. -/
theorem three_dvd_b {b q : ℕ} (h3 : 3 ∣ b * q) (hq : q.Prime) (h5q : 5 < q) : 3 ∣ b := by
  have hq3 : ¬ 3 ∣ q := by
    intro h
    have := Nat.Prime.eq_one_or_self_of_dvd hq 3 h
    omega
  rcases Nat.prime_three.dvd_mul.mp h3 with hb3 | hq3'
  . exact hb3
  . exact absurd hq3' hq3

/-- `b.factorization 3 = 1`: the leaf bounds the 3-exponent of `b` above by 1, and `3 | b` bounds it
below by 1. So the leaf's `n` is exactly once divisible by 3. -/
theorem v3_eq_one {b : ℕ} (hb : 1 < b) (h : b.factorization 3 ≤ 1) (h3 : 3 ∣ b) :
    b.factorization 3 = 1 := by
  refine Nat.le_antisymm h ?_
  by_contra hz
  have h0 : b.factorization 3 = 0 := by omega
  rw [Nat.factorization_eq_zero_iff] at h0
  rcases h0 with hp | hd | hn
  . exact absurd Nat.prime_three hp
  . exact absurd h3 hd
  . omega

/-- `15 | b`: the 3 and the 5 are coprime and both divide `b`. -/
theorem fifteen_dvd_b {b : ℕ} (h3 : 3 ∣ b) (h5 : 5 ∣ b) : 15 ∣ b := by
  have hc : Nat.Coprime 3 5 := by decide
  simpa using Nat.Coprime.mul_dvd_of_dvd_of_dvd hc h3 h5

/-- `15 * q | b * q`, i.e. the leaf's `n` is at least `15 * q` with `7 <= q`. -/
theorem fifteen_mul_q_dvd {b q : ℕ} (h3 : 3 ∣ b) (h5 : 5 ∣ b) : 15 * q ∣ b * q := by
  simpa [Nat.mul_comm] using Nat.mul_dvd_mul_left q (fifteen_dvd_b h3 h5)

end OMAH1
