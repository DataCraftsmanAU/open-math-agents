import OMAReductions.R_oeis_a100949_R1
import Mathlib

/-!
# Proof of `oeis-a100949.R1.H1`

`H1` is the range `n <= 50` of Marnell's conjecture on A100949: every `n > 10` is a sum of a prime
and a semiprime, so `a n`, the number of primes `p < n` with `n - p` a semiprime, is positive.

The semiprime predicate is `ArithmeticFunction.cardFactors m = 2`, and `cardFactors` counts the
factors of `Nat.primeFactorsList`, a definition by well-founded recursion. The kernel cannot
iota-reduce that, so `decide` on `IsSemiprime (n - p)` gets stuck: this predicate never computes.
Two lemmas carry the work instead. A product of two primes has exactly two prime factors
(`cardFactors_mul` with `cardFactors_apply_prime`), and one member of the counted `Finset` makes
its cardinal positive (`Finset.card_pos`). The table is one prime part per `n` from 11 to 50.
-/

namespace OMA.A100949

open OMA.S_oeis_a100949

/-- A product of two primes is a semiprime: two prime factors, counted with multiplicity. -/
theorem semi {u v : Nat} (hu : Nat.Prime u) (hv : Nat.Prime v) : IsSemiprime (u * v) := by
  show ArithmeticFunction.cardFactors (u * v) = 2
  rw [ArithmeticFunction.cardFactors_mul hu.ne_zero hv.ne_zero,
    ArithmeticFunction.cardFactors_apply_prime hu, ArithmeticFunction.cardFactors_apply_prime hv]

/-- A prime part below `n` whose complement is a semiprime is a witness that `a n` is positive. -/
theorem pos_of_part {n p : Nat} (hp : Nat.Prime p) (hs : IsSemiprime (n - p)) (hlt : p < n) :
    0 < a n := by
  have hm : p ∈ (Finset.range n).filter (fun q => q.Prime ∧ IsSemiprime (n - q)) := by
    rw [Finset.mem_filter]
    exact ⟨Finset.mem_range.mpr hlt, hp, hs⟩
  have hcard : 0 < ((Finset.range n).filter (fun q => q.Prime ∧ IsSemiprime (n - q))).card := by
    exact Finset.card_pos.mpr ⟨p, hm⟩
  simpa [a] using hcard

end OMA.A100949

theorem OMA.solution : OMA.R_oeis_a100949_R1.H1 := by
  intro n hn hpos
  interval_cases n

  · exact OMA.A100949.pos_of_part (n := 11) (p := 2) (by norm_num : Nat.Prime 2)
      (OMA.A100949.semi (by norm_num : Nat.Prime 3) (by norm_num : Nat.Prime 3)) (by decide)
  · exact OMA.A100949.pos_of_part (n := 12) (p := 2) (by norm_num : Nat.Prime 2)
      (OMA.A100949.semi (by norm_num : Nat.Prime 2) (by norm_num : Nat.Prime 5)) (by decide)
  · exact OMA.A100949.pos_of_part (n := 13) (p := 3) (by norm_num : Nat.Prime 3)
      (OMA.A100949.semi (by norm_num : Nat.Prime 2) (by norm_num : Nat.Prime 5)) (by decide)
  · exact OMA.A100949.pos_of_part (n := 14) (p := 5) (by norm_num : Nat.Prime 5)
      (OMA.A100949.semi (by norm_num : Nat.Prime 3) (by norm_num : Nat.Prime 3)) (by decide)
  · exact OMA.A100949.pos_of_part (n := 15) (p := 5) (by norm_num : Nat.Prime 5)
      (OMA.A100949.semi (by norm_num : Nat.Prime 2) (by norm_num : Nat.Prime 5)) (by decide)
  · exact OMA.A100949.pos_of_part (n := 16) (p := 2) (by norm_num : Nat.Prime 2)
      (OMA.A100949.semi (by norm_num : Nat.Prime 2) (by norm_num : Nat.Prime 7)) (by decide)
  · exact OMA.A100949.pos_of_part (n := 17) (p := 2) (by norm_num : Nat.Prime 2)
      (OMA.A100949.semi (by norm_num : Nat.Prime 3) (by norm_num : Nat.Prime 5)) (by decide)
  · exact OMA.A100949.pos_of_part (n := 18) (p := 3) (by norm_num : Nat.Prime 3)
      (OMA.A100949.semi (by norm_num : Nat.Prime 3) (by norm_num : Nat.Prime 5)) (by decide)
  · exact OMA.A100949.pos_of_part (n := 19) (p := 5) (by norm_num : Nat.Prime 5)
      (OMA.A100949.semi (by norm_num : Nat.Prime 2) (by norm_num : Nat.Prime 7)) (by decide)
  · exact OMA.A100949.pos_of_part (n := 20) (p := 5) (by norm_num : Nat.Prime 5)
      (OMA.A100949.semi (by norm_num : Nat.Prime 3) (by norm_num : Nat.Prime 5)) (by decide)
  · exact OMA.A100949.pos_of_part (n := 21) (p := 7) (by norm_num : Nat.Prime 7)
      (OMA.A100949.semi (by norm_num : Nat.Prime 2) (by norm_num : Nat.Prime 7)) (by decide)
  · exact OMA.A100949.pos_of_part (n := 22) (p := 7) (by norm_num : Nat.Prime 7)
      (OMA.A100949.semi (by norm_num : Nat.Prime 3) (by norm_num : Nat.Prime 5)) (by decide)
  · exact OMA.A100949.pos_of_part (n := 23) (p := 2) (by norm_num : Nat.Prime 2)
      (OMA.A100949.semi (by norm_num : Nat.Prime 3) (by norm_num : Nat.Prime 7)) (by decide)
  · exact OMA.A100949.pos_of_part (n := 24) (p := 2) (by norm_num : Nat.Prime 2)
      (OMA.A100949.semi (by norm_num : Nat.Prime 2) (by norm_num : Nat.Prime 11)) (by decide)
  · exact OMA.A100949.pos_of_part (n := 25) (p := 3) (by norm_num : Nat.Prime 3)
      (OMA.A100949.semi (by norm_num : Nat.Prime 2) (by norm_num : Nat.Prime 11)) (by decide)
  · exact OMA.A100949.pos_of_part (n := 26) (p := 5) (by norm_num : Nat.Prime 5)
      (OMA.A100949.semi (by norm_num : Nat.Prime 3) (by norm_num : Nat.Prime 7)) (by decide)
  · exact OMA.A100949.pos_of_part (n := 27) (p := 2) (by norm_num : Nat.Prime 2)
      (OMA.A100949.semi (by norm_num : Nat.Prime 5) (by norm_num : Nat.Prime 5)) (by decide)
  · exact OMA.A100949.pos_of_part (n := 28) (p := 2) (by norm_num : Nat.Prime 2)
      (OMA.A100949.semi (by norm_num : Nat.Prime 2) (by norm_num : Nat.Prime 13)) (by decide)
  · exact OMA.A100949.pos_of_part (n := 29) (p := 3) (by norm_num : Nat.Prime 3)
      (OMA.A100949.semi (by norm_num : Nat.Prime 2) (by norm_num : Nat.Prime 13)) (by decide)
  · exact OMA.A100949.pos_of_part (n := 30) (p := 5) (by norm_num : Nat.Prime 5)
      (OMA.A100949.semi (by norm_num : Nat.Prime 5) (by norm_num : Nat.Prime 5)) (by decide)
  · exact OMA.A100949.pos_of_part (n := 31) (p := 5) (by norm_num : Nat.Prime 5)
      (OMA.A100949.semi (by norm_num : Nat.Prime 2) (by norm_num : Nat.Prime 13)) (by decide)
  · exact OMA.A100949.pos_of_part (n := 32) (p := 7) (by norm_num : Nat.Prime 7)
      (OMA.A100949.semi (by norm_num : Nat.Prime 5) (by norm_num : Nat.Prime 5)) (by decide)
  · exact OMA.A100949.pos_of_part (n := 33) (p := 7) (by norm_num : Nat.Prime 7)
      (OMA.A100949.semi (by norm_num : Nat.Prime 2) (by norm_num : Nat.Prime 13)) (by decide)
  · exact OMA.A100949.pos_of_part (n := 34) (p := 13) (by norm_num : Nat.Prime 13)
      (OMA.A100949.semi (by norm_num : Nat.Prime 3) (by norm_num : Nat.Prime 7)) (by decide)
  · exact OMA.A100949.pos_of_part (n := 35) (p := 2) (by norm_num : Nat.Prime 2)
      (OMA.A100949.semi (by norm_num : Nat.Prime 3) (by norm_num : Nat.Prime 11)) (by decide)
  · exact OMA.A100949.pos_of_part (n := 36) (p := 2) (by norm_num : Nat.Prime 2)
      (OMA.A100949.semi (by norm_num : Nat.Prime 2) (by norm_num : Nat.Prime 17)) (by decide)
  · exact OMA.A100949.pos_of_part (n := 37) (p := 2) (by norm_num : Nat.Prime 2)
      (OMA.A100949.semi (by norm_num : Nat.Prime 5) (by norm_num : Nat.Prime 7)) (by decide)
  · exact OMA.A100949.pos_of_part (n := 38) (p := 3) (by norm_num : Nat.Prime 3)
      (OMA.A100949.semi (by norm_num : Nat.Prime 5) (by norm_num : Nat.Prime 7)) (by decide)
  · exact OMA.A100949.pos_of_part (n := 39) (p := 5) (by norm_num : Nat.Prime 5)
      (OMA.A100949.semi (by norm_num : Nat.Prime 2) (by norm_num : Nat.Prime 17)) (by decide)
  · exact OMA.A100949.pos_of_part (n := 40) (p := 2) (by norm_num : Nat.Prime 2)
      (OMA.A100949.semi (by norm_num : Nat.Prime 2) (by norm_num : Nat.Prime 19)) (by decide)
  · exact OMA.A100949.pos_of_part (n := 41) (p := 2) (by norm_num : Nat.Prime 2)
      (OMA.A100949.semi (by norm_num : Nat.Prime 3) (by norm_num : Nat.Prime 13)) (by decide)
  · exact OMA.A100949.pos_of_part (n := 42) (p := 3) (by norm_num : Nat.Prime 3)
      (OMA.A100949.semi (by norm_num : Nat.Prime 3) (by norm_num : Nat.Prime 13)) (by decide)
  · exact OMA.A100949.pos_of_part (n := 43) (p := 5) (by norm_num : Nat.Prime 5)
      (OMA.A100949.semi (by norm_num : Nat.Prime 2) (by norm_num : Nat.Prime 19)) (by decide)
  · exact OMA.A100949.pos_of_part (n := 44) (p := 5) (by norm_num : Nat.Prime 5)
      (OMA.A100949.semi (by norm_num : Nat.Prime 3) (by norm_num : Nat.Prime 13)) (by decide)
  · exact OMA.A100949.pos_of_part (n := 45) (p := 7) (by norm_num : Nat.Prime 7)
      (OMA.A100949.semi (by norm_num : Nat.Prime 2) (by norm_num : Nat.Prime 19)) (by decide)
  · exact OMA.A100949.pos_of_part (n := 46) (p := 7) (by norm_num : Nat.Prime 7)
      (OMA.A100949.semi (by norm_num : Nat.Prime 3) (by norm_num : Nat.Prime 13)) (by decide)
  · exact OMA.A100949.pos_of_part (n := 47) (p := 13) (by norm_num : Nat.Prime 13)
      (OMA.A100949.semi (by norm_num : Nat.Prime 2) (by norm_num : Nat.Prime 17)) (by decide)
  · exact OMA.A100949.pos_of_part (n := 48) (p := 2) (by norm_num : Nat.Prime 2)
      (OMA.A100949.semi (by norm_num : Nat.Prime 2) (by norm_num : Nat.Prime 23)) (by decide)
  · exact OMA.A100949.pos_of_part (n := 49) (p := 3) (by norm_num : Nat.Prime 3)
      (OMA.A100949.semi (by norm_num : Nat.Prime 2) (by norm_num : Nat.Prime 23)) (by decide)
  · exact OMA.A100949.pos_of_part (n := 50) (p := 11) (by norm_num : Nat.Prime 11)
      (OMA.A100949.semi (by norm_num : Nat.Prime 3) (by norm_num : Nat.Prime 13)) (by decide)
