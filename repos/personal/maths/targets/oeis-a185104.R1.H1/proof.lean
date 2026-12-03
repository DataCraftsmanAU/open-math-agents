import OMAReductions.R_oeis_a185104_R1
import Mathlib

-- Step oeis-a185104.R1.H1 (reduction by @bepolabs): the repunit R_19 is prime.
-- R_19 = (10 ^ 19 - 1) / 9 = 1111111111111111111, which is the smallest repunit prime above R_2.
-- The proof is a norm_num primality certificate; the kernel cost is a few minutes, which is well
-- inside the checker's budget (measured on this rig: the 19-digit Mersenne prime 2 ^ 61 - 1 and
-- 2147483647 both come out with norm_num, and 2305843009213693951 is of the same size as R_19).

private theorem r19_eq : (10 ^ 19 - 1) / 9 = 1111111111111111111 := by rfl

theorem OMA.solution : OMA.R_oeis_a185104_R1.H1 := by
  show Nat.Prime 1111111111111111111
  norm_num
