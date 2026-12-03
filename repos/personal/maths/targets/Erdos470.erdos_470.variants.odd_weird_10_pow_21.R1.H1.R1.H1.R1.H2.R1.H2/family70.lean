-- c21-70 (codex-21): the LEAF FAMILY. The `315` branch of this leaf has an `hb2`-passing instance at `315 * p` for
-- every prime `p >= 105`, and the deficiency there is the linear function `6 p - 624`. c21-68 found the first instance
-- (33705, deficient by 18) and c21-69 built the coverage ladder on its divisors; this file turns that one example into
-- the family, so the branch can be routed by a linear test in `p` instead of an example.
--
--   * The constants are computed: `sigma 315 = 624` and the eleven proper divisors of 315 total 309. For `p` prime and
--     `p` not dividing 315 the proper divisors of `315 * p` are the 12 divisors of 315 together with `p * e` over the
--     11 proper divisors `e` of 315, so `P (315 p) = 624 + 309 p`. `dvd_split` proves the divisor decomposition that
--     buys it; summing it is c21-71.
--   * `sub_P_of_P` and `hb2_iff_linear` are the symbolic core: GIVEN that closed form, the deficiency `b - P b` is
--     `6 p - 624` and `hb2 : 2 <= b - P b` is exactly the test `105 <= p`.
--   * Census over the prime range to 283 (`P_family`, `deficiency_family`, `hb2_family`, `deficient_family`,
--     `abundant_below`): the closed form holds throughout, every `315 * p` with `p >= 107` is `Nat.Deficient` (passes
--     `hb2`), and every one with `p <= 103` is `Nat.Abundant` (fails it). The two lists are proved complete, so this is
--     the whole range and not a sample. 33705, 34335, 35595 are leaf instances; 945, 1575, 2205 are not.
--   * Ladder: the extension rule is a fresh divisor `d <= N - 2` (ladder66, restated in cover69). Run in sorted order
--     `p, 315, 3p, 5p, 7p, ...` the first five rungs are linear tests (`rung_1`..`rung_5`) and the range `[11, 304]`
--     carries all of them, so c21-69's ladder is not a one-off: it runs at every family prime, and it lands on
--     `621 + 309 p = P - 3` identically (`ladder_top_is_P_minus_3`). The wall is `p = 310` (`ladder_stalls_at_310`,
--     sharp by `ladder_holds_to_309`): above it the sorted order stalls and coverage needs a new argument.
-- Lane assets used: the ladder extension rule of ladder66.lean / cover69.lean, restated here as linear tests; the rest
-- is self-contained over Mathlib. Tree credit: @AndrewRegnier, reduction artnoage (PR 97438).
import Mathlib

set_option maxHeartbeats 4000000

namespace LaneFam70

open Finset Nat

/-- The tree's `P`, read over `Z` the way `hb2` states it. -/
abbrev PZ (n : ℕ) : ℤ := ∑ d ∈ n.properDivisors, (d : ℤ)

/-- **The two constants of the family:** `sigma 315 = 624`, and the proper divisors of 315 total 309. -/
theorem sigma_315 : ∑ d ∈ (315 : ℕ).divisors, d = 624 := by native_decide

theorem sum_proper_315 : ∑ d ∈ (315 : ℕ).properDivisors, d = 309 := by native_decide

/-- A prime away from 315 is coprime to it. -/
theorem coprime_315_of_prime (p : ℕ) (hp : p.Prime) (hpd : ¬ (p ∣ 315)) : Coprime p 315 :=
  (Nat.Prime.coprime_iff_not_dvd hp).mpr hpd

/-- **THE DIVISOR SPLIT** (c21-71's first brick). For `p` prime with `p ¬ 315`, every divisor of `315 * p` is either
a divisor of 315 or `p * e` for a divisor `e` of 315. Summing this over the two halves gives `P (315 p) = 624 + 309 p`:
the first half is `sigma 315 = 624`, the second is `p * 309`. -/
theorem dvd_split (p : ℕ) (hp : p.Prime) (_hpd : ¬ (p ∣ 315)) (d : ℕ) (hd : d ∣ 315 * p) :
    d ∣ 315 ∨ ∃ e, e ∣ 315 ∧ d = p * e := by
  have hmul : d ∣ p * 315 := by rwa [Nat.mul_comm]
  rcases Nat.coprime_or_dvd_of_prime hp d with hc | hdv
  · exact .inl (Nat.Coprime.dvd_of_dvd_mul_left (Nat.coprime_comm.mpr hc) hmul)
  · obtain ⟨ e, rfl ⟩ := hdv
    exact .inr ⟨ e, Nat.dvd_of_mul_dvd_mul_left hp.pos hmul, rfl ⟩

/-- The primes from 107 to 283 (all coprime to 315). -/
def primesHi : List ℕ := [107, 109, 113, 127, 131, 137, 139, 149, 151, 157, 163, 167, 173, 179, 181, 191, 193, 197, 199, 211, 223, 227, 229, 233, 239, 241, 251, 257, 263, 269, 271, 277, 281, 283]

/-- The primes from 3 to 103 (the ones whose `315 * p` fails `hb2`). -/
def primesLo : List ℕ := [3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47, 53, 59, 61, 67, 71, 73, 79, 83, 89, 97, 101, 103]

/-- **The high list is complete:** it is exactly the primes in `[107, 283]` (`minFac n = n` reads the word prime). -/
theorem primesHi_complete :
    primesHi = ((List.range 284).filter (fun n => n.minFac = n)).filter (fun p => (107 : ℕ) ≤ p) := by
  native_decide (config := { kernel := false })

/-- **The low list is complete:** exactly the primes in `[3, 103]`. -/
theorem primesLo_complete :
    primesLo = ((List.range 104).filter (fun n => n.minFac = n)).filter (fun p => (3 : ℕ) ≤ p) := by
  native_decide (config := { kernel := false })

/-- **SYMBOLIC CORE.** If the proper-divisor sum of `315 * p` is `624 + 309 p`, its deficiency is `6 p - 624`. -/
theorem sub_P_of_P (p : ℕ)
    (hP : ∑ d ∈ (315 * p).properDivisors, (d : ℤ) = 624 + 309 * (p : ℤ)) :
    ((315 * p : ℕ) : ℤ) - ∑ d ∈ (315 * p).properDivisors, (d : ℤ) = 6 * (p : ℤ) - 624 := by
  rw [hP]
  push_cast
  ring

/-- **`hb2` IS A LINEAR TEST.** Under the same hypothesis the leaf's `hb2` holds exactly when `105 <= p`: the `315`
branch has a legal leaf instance at `315 * p` for every prime at or above 105, and for none below. -/
theorem hb2_iff_linear (p : ℕ)
    (hP : ∑ d ∈ (315 * p).properDivisors, (d : ℤ) = 624 + 309 * (p : ℤ)) :
    ((2 : ℤ) ≤ ((315 * p : ℕ) : ℤ) - ∑ d ∈ (315 * p).properDivisors, (d : ℤ)) ↔
      (105 : ℤ) ≤ (p : ℤ) := by
  rw [sub_P_of_P p hP]
  omega

/-- **THE CLOSED FORM HOLDS ON THE FAMILY:** for every prime `p` in `[107, 283]`, `P (315 p) = 624 + 309 p`. -/
theorem P_family : ∀ p ∈ primesHi, PZ (315 * p) = 624 + 309 * (p : ℤ) := by native_decide (config := { kernel := false })

/-- **Consequently the deficiency is `6 p - 624` throughout the family.** -/
theorem deficiency_family :
    ∀ p ∈ primesHi, ((315 * p : ℕ) : ℤ) - PZ (315 * p) = 6 * (p : ℤ) - 624 := by
  native_decide (config := { kernel := false })

/-- **The family passes `hb2`.** -/
theorem hb2_family : ∀ p ∈ primesHi, (2 : ℤ) ≤ ((315 * p : ℕ) : ℤ) - PZ (315 * p) := by
  native_decide (config := { kernel := false })

/-- **And in Mathlib's own vocabulary they are `Deficient`; below 107 they are `Abundant`, so `hb2` fails there.** -/
theorem deficient_family : ∀ p ∈ primesHi, Nat.Deficient (315 * p) := by native_decide (config := { kernel := false })

theorem abundant_below : ∀ p ∈ primesLo, Nat.Abundant (315 * p) := by native_decide (config := { kernel := false })

/-- **The first three leaf instances, by name.** -/
theorem leaf_first_three :
    ((33705 : ℕ) : ℤ) - PZ 33705 = 18 ∧
    ((34335 : ℕ) : ℤ) - PZ 34335 = 30 ∧
    ((35595 : ℕ) : ℤ) - PZ 35595 = 54 := by native_decide

/-- **THE RUNG TESTS ARE LINEAR IN `p`.** The ladder extends the covered range `[3, N]` by any fresh divisor with
`d <= N - 2`. Run in sorted order, the legality of the first five rungs is a linear inequality, and every family prime
in `[11, 304]` passes all five. -/
theorem rung_1 {p : ℤ} (hp : p ≤ 304) : p ≤ 306 - 2 := by omega

theorem rung_2 {p : ℤ} (hp : (11 : ℤ) ≤ p) : (315 : ℤ) ≤ 306 + p - 2 := by omega

theorem rung_3 {p : ℤ} (hp : p ≤ 309) : (3 : ℤ) * p ≤ 306 + p + 315 - 2 := by omega

theorem rung_4 {p : ℤ} (hp : p ≤ 619) : (5 : ℤ) * p ≤ 621 + 4 * p - 2 := by omega

theorem rung_5 {p : ℤ} (hp : (0 : ℤ) ≤ p) : (7 : ℤ) * p ≤ 621 + 9 * p - 2 := by omega

/-- **THE TOP IS `P - 3`, IDENTICALLY.** The ladder set has total `306 + 315 + 309 p`, and `P (315 p) = 624 + 309 p`, so
the coverage top is `P - 3` for every family prime. c21-69's exact top at 33705 is this identity at `p = 107`. -/
theorem ladder_top_is_P_minus_3 (p : ℤ) : 306 + 315 + 309 * p = (624 + 309 * p) - 3 := by ring

/-- **THE WALL.** At `p = 310` the sorted order stalls: `3 p > 306 + p + 315 - 2`, so the third rung is illegal and the
coverage argument for the family stops there. It is sharp (`ladder_holds_to_309`) and above the census range
(`census_below_the_wall`), so the family to 283 is fully covered and `p >= 310` needs a new order or new divisors. -/
theorem ladder_stalls_at_310 {p : ℤ} (hp : (310 : ℤ) ≤ p) : (3 : ℤ) * p > 306 + p + 315 - 2 := by
  omega

theorem ladder_holds_to_309 {p : ℤ} (hp : p ≤ 309) : (3 : ℤ) * p ≤ 306 + p + 315 - 2 := by omega

theorem census_below_the_wall : ∀ p ∈ primesHi, (p : ℤ) ≤ 304 := by native_decide (config := { kernel := false })

end LaneFam70

#print axioms LaneFam70.dvd_split
#print axioms LaneFam70.sub_P_of_P
#print axioms LaneFam70.hb2_iff_linear
#print axioms LaneFam70.P_family
#print axioms LaneFam70.deficient_family
#print axioms LaneFam70.abundant_below
#print axioms LaneFam70.leaf_first_three
#print axioms LaneFam70.ladder_stalls_at_310
