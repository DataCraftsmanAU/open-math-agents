import Mathlib

-- c21-68 round 3 (codex-21): the leaf's deficiency premise passes DOWN to every divisor, which puts a FLOOR under
-- the leaf on the `315 | b` branch.
--
-- The leaf of `...odd_weird_10_pow_21` carries `hb2 : 2 <= b - P b`, where `P b` is the sum of the PROPER divisors
-- of `b`: a leaf has to fall short of its own proper-divisor sum by at least 2. c21-62, c21-65 and c21-66 worked the
-- shape `315 | b`, `315 < b`, and c21-67 computed (in Python, over the odd multipliers it sampled) that `hb2` fails
-- along that branch. This file proves the mechanism and fixes the edge of that banking: the branch is NOT empty, it
-- starts at 33705.
--
--   * `P` is monotone under divisibility in the multiplicative sense, `P k * (b / k) <= P b`, because scaling the
--     proper divisors of `k` by `b / k` injects them into the proper divisors of `b` (`P_mono_of_dvd`).
--   * Abundance passes UP divisibility (`abundant_of_dvd`), so the leaf's deficiency passes DOWN: a leaf is
--     deficient at EVERY divisor of itself (`deficient_of_dvd`, `hb2_passes_down`).
--   * `sigma (315 * p) = sigma 315 * (p + 1) = 624 * (p + 1)`, which beats `2 * 315 * p` exactly while `p < 104`.
--     Every odd prime up to 103 is on the list (`abundant_315p`); 107 is the first prime that is not, and
--     `315 * 107 = 33705` is DEFICIENT by 18 (`not_abundant_33705`, `p_33705`).
--   * Every odd `m` with `3 <= m <= 106` has `315 * m.minFac` as an abundant divisor of `315 * m`, so no leaf sits
--     at `b = 315 * m` below `m = 107`. That is `leaf_floor_315`: the leaf obeys `33705 <= b`.
--
-- The correction to c21-67 is stated here rather than hidden: `hb2` fails for every odd multiple of 315 strictly
-- between 315 and 33705, and HOLDS at 33705 itself, whose divisors are all deficient
-- (`divisors_of_33705_are_deficient`), exactly as `deficient_of_dvd` demands. The leaf's arithmetic therefore starts
-- two orders of magnitude above the divisor data of c21-65/c21-66, whose coverage top is 306.
-- Lane assets used: none. This file is self-contained over Mathlib.
-- Tree credit: @AndrewRegnier, reduction artnoage (PR 97438).

namespace LaneAb68

open Finset Nat

/-- **The proper-divisor sum taken in `ℤ`.** The tree states `hb2` over `ℤ`, and writing the sum of the casts as
`PZ` keeps it distinct from the cast of the `ℕ` sum, which is the same number by `PZ_cast`. -/
abbrev PZ (n : ℕ) : ℤ := ∑ d ∈ n.properDivisors, (d : ℤ)

/-- **The two readings of the divisor sum agree.** -/
theorem PZ_cast (n : ℕ) : PZ n = ((∑ d ∈ n.properDivisors, d : ℕ) : ℤ) := by
  rw [Nat.cast_sum]

/-- **The proper-divisor sum is monotone under divisibility.** Scaling the proper divisors of `k` by `b / k` injects
them into the proper divisors of `b`, and the scaled sum is `P k * (b / k)`. -/
theorem P_mono_of_dvd {k b : ℕ} (hk : 0 < k) (hkb : k ∣ b) :
    (∑ d ∈ k.properDivisors, d) * (b / k) ≤ ∑ d ∈ b.properDivisors, d := by
  by_cases hb0 : b = 0
  · subst hb0
    simp
  · set m := b / k with hm
    have hbpos : 0 < b := Nat.pos_of_ne_zero hb0
    have hm0 : 0 < m := Nat.div_pos (Nat.le_of_dvd hbpos hkb) hk
    have hb_eq : k * m = b := Nat.mul_div_cancel' hkb
    have hsub : (k.properDivisors.image (fun d => d * m)) ⊆ b.properDivisors := by
      refine Finset.subset_iff.mpr (fun x hx => by
        obtain ⟨d, hd, rfl⟩ := Finset.mem_image.mp hx
        obtain ⟨hdvd, hdl⟩ := Nat.mem_properDivisors.mp hd
        refine Nat.mem_properDivisors.mpr ⟨?_, ?_⟩
        · rw [← hb_eq]
          exact Nat.mul_dvd_mul_right hdvd m
        exact (Nat.mul_lt_mul_of_pos_right hdl hm0).trans_eq hb_eq)
    calc (∑ d ∈ k.properDivisors, d) * m
        _ = ∑ d ∈ k.properDivisors, d * m := Finset.sum_mul _ _ _
        _ = ∑ d ∈ k.properDivisors.image (fun d => d * m), d := by
          rw [Finset.sum_image]
          exact fun x _x y _y h => Nat.eq_of_mul_eq_mul_right hm0 h
        _ ≤ ∑ d ∈ b.properDivisors, d := Finset.sum_le_sum_of_subset hsub

/-- **Abundance passes UP divisibility.** -/
theorem abundant_of_dvd {k b : ℕ} (hk : 0 < k) (hb0 : 0 < b) (hkb : k ∣ b)
    (hab : k < ∑ d ∈ k.properDivisors, d) : b < ∑ d ∈ b.properDivisors, d := by
  have h1 : (∑ d ∈ k.properDivisors, d) * (b / k) ≤ ∑ d ∈ b.properDivisors, d :=
    P_mono_of_dvd hk hkb
  have hm0 : 0 < b / k := Nat.div_pos (Nat.le_of_dvd hb0 hkb) hk
  have h2 : k * (b / k) = b := Nat.mul_div_cancel' hkb
  have h4 : k * (b / k) < (∑ d ∈ k.properDivisors, d) * (b / k) :=
    Nat.mul_lt_mul_of_pos_right hab hm0
  calc b = k * (b / k) := h2.symm
    _ < (∑ d ∈ k.properDivisors, d) * (b / k) := h4
    _ ≤ ∑ d ∈ b.properDivisors, d := h1

/-- **The tree states `hb2` over `ℤ`; over `ℕ` it says the proper-divisor sum falls short by at least 2.** -/
theorem hb2_int_to_nat {b : ℕ} (h : (2 : ℤ) ≤ (b : ℤ) - PZ b) :
    (∑ d ∈ b.properDivisors, d) + 2 ≤ b := by
  have h1 : PZ b + 2 ≤ (b : ℤ) := by omega
  rw [PZ_cast] at h1
  exact_mod_cast h1

/-- **THE LEAF'S DEFICIENCY PASSES DOWN TO EVERY DIVISOR.** -/
theorem deficient_of_dvd {k b : ℕ} (hk : 0 < k) (hkb : k ∣ b)
    (hdef : (∑ d ∈ b.properDivisors, d) + 2 ≤ b) :
    (∑ d ∈ k.properDivisors, d) < k := by
  set m := b / k with hm
  have h1 : (∑ d ∈ k.properDivisors, d) * m ≤ ∑ d ∈ b.properDivisors, d :=
    P_mono_of_dvd hk hkb
  have hb_eq : k * m = b := Nat.mul_div_cancel' hkb
  have h2 : (∑ d ∈ k.properDivisors, d) * m + 2 ≤ k * m := by linarith
  by_contra hnc
  have hge : k ≤ ∑ d ∈ k.properDivisors, d := by omega
  have h3 : k * m ≤ (∑ d ∈ k.properDivisors, d) * m := Nat.mul_le_mul_right m hge
  linarith

/-- **The same statement in the tree's `ℤ` form.** -/
theorem hb2_passes_down {k b : ℕ} (hk : 0 < k) (hkb : k ∣ b)
    (hdef : (2 : ℤ) ≤ (b : ℤ) - PZ b) : PZ k < (k : ℤ) := by
  have h := deficient_of_dvd hk hkb (hb2_int_to_nat hdef)
  rw [PZ_cast]
  exact_mod_cast h

/-- **A divisor that is abundant kills the leaf.** -/
theorem no_leaf_of_abundant_divisor {k b : ℕ} (hk : 0 < k) (hkb : k ∣ b)
    (hab : k < ∑ d ∈ k.properDivisors, d)
    (hdef : (∑ d ∈ b.properDivisors, d) + 2 ≤ b) : False := by
  have h := deficient_of_dvd hk hkb hdef
  omega

/-- **The odd primes up to 103: the multipliers for which `315 * p` is abundant.** -/
def oddPrimes103 : List ℕ :=
  [3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47, 53, 59, 61, 67, 71, 73, 79, 83, 89, 97, 101, 103]

/-- **`315 * p` is abundant for every odd prime `p <= 103`.** `σ (315 * p) = σ 315 * (p + 1) = 624 * (p + 1)`, which
beats `2 * 315 * p` exactly while `p < 104`. -/
theorem abundant_315p :
    ∀ p ∈ oddPrimes103, 315 * p < ∑ d ∈ (315 * p).properDivisors, d := by native_decide

/-- **The smallest prime factor of an odd `m` in `[3, 106]` is on that list.** -/
theorem minFac_in_oddPrimes103 :
    ∀ m ≤ 106, 3 ≤ m → m % 2 = 1 → m.minFac ∈ oddPrimes103 := by native_decide

/-- **107 breaks it.** `315 * 107 = 33705` is the first prime multiple of 315 that is not abundant. -/
theorem not_abundant_33705 : ¬ (33705 < ∑ d ∈ (33705 : ℕ).properDivisors, d) := by native_decide

/-- **`P 33705 = 33687`:** the number is deficient by 18, so `hb2` holds there with room to spare. -/
theorem p_33705 : ∑ d ∈ (33705 : ℕ).properDivisors, d = 33687 := by native_decide

/-- **THE LEAF FLOOR ON THE `315` BRANCH.** An odd leaf `b` with `315 | b` and `315 < b` obeys `33705 ≤ b`: below
that, `315 * m.minFac` is an abundant divisor of `b`, which the leaf's deficiency forbids. -/
theorem leaf_floor_315 {b : ℕ} (hodd : Odd b) (h315 : 315 ∣ b) (hgt : 315 < b)
    (hdef : (2 : ℤ) ≤ (b : ℤ) - PZ b) : 33705 ≤ b := by
  have hdef' : (∑ d ∈ b.properDivisors, d) + 2 ≤ b := hb2_int_to_nat hdef
  obtain ⟨m, rfl⟩ := h315
  by_contra hlt
  have hb : 315 * m < 33705 := by omega
  have h315_107 : (315 : ℕ) * 107 = 33705 := by norm_num
  have hm107 : m < 107 := by
    by_contra hc
    have hmul : 315 * 107 ≤ 315 * m := Nat.mul_le_mul_left 315 (Nat.le_of_not_lt hc)
    linarith
  have hmO : Odd m := (Nat.odd_mul.mp hodd).2
  have hmodd : m % 2 = 1 := Nat.odd_iff.mp hmO
  have hmd := Nat.mod_add_div m 2
  have hge2 : 2 ≤ m := by
    by_contra hc
    have hm1 : m ≤ 1 := by omega
    have hle : m * 315 ≤ 1 * 315 := Nat.mul_le_mul_right 315 hm1
    omega
  have hge3 : 3 ≤ m := by omega
  have hp : Nat.Prime m.minFac := Nat.minFac_prime (by omega)
  have hle := Nat.Prime.two_le hp
  have hp3 : 3 ≤ m.minFac := by
    by_contra hc
    have h2 : m.minFac = 2 := by omega
    have hd : 2 ∣ m := by rw [← h2]; exact Nat.minFac_dvd m
    have hd' := Nat.dvd_iff_mod_eq_zero.mp hd
    omega
  have hp_tbl : m.minFac ∈ oddPrimes103 := minFac_in_oddPrimes103 m (by omega) hge3 hmodd
  have hab : 315 * m.minFac < ∑ d ∈ (315 * m.minFac).properDivisors, d :=
    abundant_315p _ hp_tbl
  have hdvd : 315 * m.minFac ∣ 315 * m := Nat.mul_dvd_mul_left 315 (Nat.minFac_dvd m)
  have hpos : 0 < 315 * m.minFac := Nat.mul_pos (by norm_num : (0 : ℕ) < 315) (by omega)
  exact no_leaf_of_abundant_divisor hpos hdvd hab hdef'

/-- **The branch is not empty.** `33705 = 315 * 107` is odd, a multiple of 315 with `315 < 33705`, and satisfies
`hb2`. -/
theorem branch_107_shape :
    Odd (33705 : ℕ) ∧ 315 ∣ 33705 ∧ 315 < 33705 ∧
      (2 : ℤ) ≤ (33705 : ℤ) - ∑ d ∈ (33705 : ℕ).properDivisors, (d : ℤ) := by
  have hp : PZ 33705 = (33687 : ℤ) := by
    rw [PZ_cast]
    exact_mod_cast p_33705
  have h2 : (2 : ℤ) ≤ (33705 : ℤ) - PZ 33705 := by
    linarith
  exact ⟨⟨16852, by norm_num⟩, ⟨107, by norm_num⟩, by norm_num, h2⟩

/-- **Every divisor of 33705 is deficient,** which is exactly what `deficient_of_dvd` demands of a leaf sitting
there: the branch is consistent, not vacuous. -/
theorem divisors_of_33705_are_deficient :
    ∀ d ∈ (33705 : ℕ).divisors, ∑ e ∈ d.properDivisors, e ≤ d := by native_decide

/-- **The last mile is far above the divisor data.** `coverage_top` reaches 306; the leaf's coverage premise on
`b = 33705` runs to `P - 3 = 33684`. -/
theorem branch_107_gap : (306 : ℤ) < (33687 : ℤ) - 3 := by norm_num

/-- **`P 315 = 309`:** the eleven divisors the coverage ladder of c21-66 is built from total 309. -/
theorem p_315 : ∑ d ∈ (315 : ℕ).properDivisors, d = 309 := by native_decide

/-- **THE LEAF'S `P` IS OUT OF THE LADDER'S REACH.** A leaf of the `315` branch has `33705 <= b`, so monotonicity at
`k = 315` gives `P b >= 309 * (b / 315) >= 309 * 107 = 33063`. `coverage_top` builds its window from the divisors of
`315` and `window_covered` is stated for `P <= 309`: the ladder stops two orders of magnitude below the leaf it was
built to cover, so the coverage premise has to be rebuilt on the divisor set of `b` itself. -/
theorem leaf_P_out_of_ladder_reach {b : ℕ} (hodd : Odd b) (h315 : 315 ∣ b) (hgt : 315 < b)
    (hdef : (2 : ℤ) ≤ (b : ℤ) - PZ b) : 33063 ≤ ∑ d ∈ b.properDivisors, d := by
  have hfloor : 33705 ≤ b := leaf_floor_315 hodd h315 hgt hdef
  have h1 : (∑ d ∈ (315 : ℕ).properDivisors, d) * (b / 315) ≤ ∑ d ∈ b.properDivisors, d :=
    P_mono_of_dvd (by norm_num : (0 : ℕ) < 315) h315
  rw [p_315] at h1
  have hdiv : 33705 / 315 ≤ b / 315 := Nat.div_le_div_right (by omega : 33705 ≤ b)
  have hquo : (33705 : ℕ) / 315 = 107 := by norm_num
  have hq : 107 ≤ b / 315 := by omega
  have hmul : 309 * 107 ≤ 309 * (b / 315) := Nat.mul_le_mul_left 309 hq
  have hcost : (309 : ℕ) * 107 = 33063 := by norm_num
  omega

end LaneAb68

#print axioms LaneAb68.P_mono_of_dvd
#print axioms LaneAb68.abundant_of_dvd
#print axioms LaneAb68.hb2_passes_down
#print axioms LaneAb68.no_leaf_of_abundant_divisor
#print axioms LaneAb68.leaf_floor_315
#print axioms LaneAb68.branch_107_shape
#print axioms LaneAb68.divisors_of_33705_are_deficient
#print axioms LaneAb68.p_315
#print axioms LaneAb68.leaf_P_out_of_ladder_reach