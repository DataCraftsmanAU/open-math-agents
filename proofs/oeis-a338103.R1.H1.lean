import OMAReductions.R_oeis_a338103_R1
import Mathlib

/-
A338103, hypothesis H1: 4627 is a positive integer, not congruent to 0 or 2 modulo 8, that is not
x ^ 2 + y ^ 2 + z ^ 2 + w ^ 2 with x + 2 * y + 3 * z a positive power of 4.

The three numeric conditions are `decide`. For the fourth, a representation of 4627 pins every
variable at most 68, since 69 ^ 2 = 4761 > 4627, and then x + 2 * y + 3 * z <= 408 pins the
exponent at k <= 4, since 4 ^ 5 = 1024. The linear equation forces x = 4 ^ k - 2 * y - 3 * z, so
the whole search is over (k, y, z): 5 * 69 ^ 3 values, and for each the residue 4627 - x ^ 2 - y ^ 2
- z ^ 2 must be a square. no_rep tabulates that in the kernel against the literal list SQ of the
squares at most 4627.
-/

namespace OMA.A338103

private def SQ : List ℕ :=
  [0, 1, 4, 9, 16, 25, 36, 49, 64, 81, 100, 121, 144, 169, 196, 225, 256, 289, 324, 361, 400,
    441, 484, 529, 576, 625, 676, 729, 784, 841, 900, 961, 1024, 1089, 1156, 1225, 1296, 1369,
    1444, 1521, 1600, 1681, 1764, 1849, 1936, 2025, 2116, 2209, 2304, 2401, 2500, 2601, 2704,
    2809, 2916, 3025, 3136, 3249, 3364, 3481, 3600, 3721, 3844, 3969, 4096, 4225, 4356, 4489,
    4624]

set_option maxRecDepth 20000 in
set_option maxHeartbeats 4000000 in
/-- For `1 <= k <= 4` and `y, z <= 68` the value `x = 4 ^ k - 2 * y - 3 * z` that the linear equation
forces is either above 68, leaves a residue above 4627, or leaves a residue that is not a square. -/
private theorem no_rep : ∀ k ∈ List.range 5, ∀ y ∈ List.range 69, ∀ z ∈ List.range 69,
    1 ≤ k → (4 ^ k - 2 * y - 3 * z) + 2 * y + 3 * z = 4 ^ k →
      (4 ^ k - 2 * y - 3 * z) > 68 ∨
      (let s := (4 ^ k - 2 * y - 3 * z) ^ 2 + y ^ 2 + z ^ 2; s > 4627 ∨ (4627 - s) ∉ SQ) := by
  decide

end OMA.A338103

theorem OMA.solution : OMA.R_oeis_a338103_R1.H1 := by
  show 0 < 4627 ∧ 4627 % 8 ≠ 0 ∧ 4627 % 8 ≠ 2 ∧
    ¬ ∃ x y z w k : ℕ, 1 ≤ k ∧ 4627 = x ^ 2 + y ^ 2 + z ^ 2 + w ^ 2 ∧ x + 2 * y + 3 * z = 4 ^ k
  refine ⟨by decide, by decide, by decide, ?_⟩
  rintro ⟨x, y, z, w, k, hk, hsum, hlin⟩
  have hx : x ≤ 68 := by nlinarith [hsum]
  have hy : y ≤ 68 := by nlinarith [hsum]
  have hz : z ≤ 68 := by nlinarith [hsum]
  have hw : w ≤ 68 := by nlinarith [hsum]
  have hk4 : k ≤ 4 := by
    have hle : (4 : ℕ) ^ k ≤ 408 := by omega
    by_contra hc
    have hpow : (4 : ℕ) ^ 5 ≤ 4 ^ k := pow_le_pow_right' (by norm_num : (1 : ℕ) ≤ 4) (by omega)
    omega
  have hx' : x = 4 ^ k - 2 * y - 3 * z := by omega
  subst hx'
  have hkey := OMA.A338103.no_rep k (List.mem_range.mpr (by omega)) y (List.mem_range.mpr (by omega))
    z (List.mem_range.mpr (by omega)) hk hlin
  rcases hkey with hgt | hcase
  · omega
  · rcases hcase with hgt2 | hsq
    · have hle : (4 ^ k - 2 * y - 3 * z) ^ 2 + y ^ 2 + z ^ 2 ≤ 4627 := by omega
      omega
    · have hw2 : w ^ 2 ∈ OMA.A338103.SQ := by
        interval_cases w
        all_goals decide
      have hsub : 4627 - ((4 ^ k - 2 * y - 3 * z) ^ 2 + y ^ 2 + z ^ 2) = w ^ 2 := by omega
      exact hsq (by rw [hsub]; exact hw2)
