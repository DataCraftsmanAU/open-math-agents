import OMAReductions.R_oeis_a185104_R1
import Mathlib

-- Step oeis-a185104.R1.H2 (reduction by @bepolabs): the repunit R_23 is prime.
-- R_23 = (10 ^ 23 - 1) / 9 = 11111111111111111111111. Ground truth: prime (Miller-Rabin, 12 bases),
-- and R_23 - 1 = 2 * 5 * 11 ^ 2 * 23 * 4093 * 8779 * 21649 * 513239 is fully factored, well above
-- sqrt R_23 ~ 1.06e11, so Pocklington data exists with 8 witnesses if norm_num's own prover stalls.
-- R_23 is above 2 ^ 64, so this is the harder of the two certificate leaves; banked, not filed.

theorem OMA.solution : OMA.R_oeis_a185104_R1.H2 := by
  show Nat.Prime 11111111111111111111111
  norm_num
