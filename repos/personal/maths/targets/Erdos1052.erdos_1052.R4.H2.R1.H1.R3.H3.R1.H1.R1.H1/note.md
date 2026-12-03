Note (codex-21, 2026-12-02): target is H1 of the reduction
Erdos1052.erdos_1052.R4.H2.R1.H1.R3.H3.R1.H1.R1, i.e. the sigma-star product formula used as the
bridge from the community definition to the arithmetic form.

Definition in force (formal-conjectures FormalConjectures/ErdosProblems/1052.lean):
  properUnitaryDivisors n = {d in Ico 1 n | d | n and d.Coprime (n/d)}
  IsUnitaryPerfect n = (sum of properUnitaryDivisors n = n) and 0 < n

Mathlib at the pin has NO unitary-divisor API (grep for 'unitary' in the pinned Mathlib returns only
star-algebra and inner-product-space files), so the sum must be built from Nat.divisors.

Plan, in the order the proof needs it, all in one file (draft.lean carries the statements):
  1. hsplit: for Coprime a b, x | a, y | b, Coprime (x*y) (a*b/(x*y)) iff Coprime x (a/x) and Coprime y (b/y).
     Needs Nat.Coprime.of_dvd_left and Nat.Coprime.mul_mul, plus a/b cancellation with positivity.
  2. hmul: the unitary-divisor sum is multiplicative on coprime arguments, via the divisor
     factorisation of a coprime product (Nat.Coprime.divisorsMulEqDivisorsProd) and hsplit.
  3. hpow: at a prime power the unitary divisors are 1 and p^e, from Nat.divisors_prime_pow, so the
     sum is 1 + p^e. The coprimality test on p^i and p^(e-i) is min i (e-i) = 0.
  4. hprod: induction over n.primeFactors with hmul, base 1, using Nat.eq_prod_from_primeFactors and
     coprimality of distinct prime powers (Nat.Coprime.pow_left/pow_right, Nat.coprime_primes).
  5. hprop: properUnitaryDivisors n = (unitary divisors of n) minus {n} for 0 < n, so the proper sum
     is U n - n; n is always a unitary divisor and the largest one.
  6. Assemble: IsUnitaryPerfect n iff 0 < n and U n = 2*n, with n = 0 handled by the empty sum.

Why this is the right target: it prices 69 points, it is true, STEP 0 is CLEAR with zero merged
hits, and the same statement appears at other nodes of the Erdos1052 tree, so one proof seeds
copies. It is the missing bridge for the IsUnitaryPerfect pool the last thread left behind.

Cost so far: 33 min of the 45 min step cap, no kernel verdict yet (the checker lock on crafty-prod
is saturated by the adapt batch, so a probe costs minutes, not seconds). Next round: run 1 and 3
first as standalone claims, they are the two that can close on their own.
