-- # c21-105: THE FAMILY VERDICT (THE ARITHMETIC PART), STATED OVER p AND NOT NINETEEN TIMES
--
-- Leaf: Erdos470.erdos_470.variants.odd_weird_10_pow_21.R1.H1.R1.H1.R1.H2.R1.H2 (lefttosolve.com).
--
-- c21-84 to c21-104 closed the 315 family in the brief's own words: nineteen branches (107, 109, 113, 127, 131, 137,
-- 139, 149, 151, 157, 163, 167, 173, 179, 181, 191, 193, 197, 199), the tail, and the finiteness bound. Each of those
-- files repeats the same shape at one prime. This file says the shape ONCE, over p: the branch set, the coefficient
-- 6p - 624 and where it beats 2p (c21-94), the window ceiling 624 (p + 1) / (6p - 624) and the PROOF that the family
-- ENDS AT 199 (from 211 the ceiling falls under the least admissible q, so the window is empty: see extent below), the
-- nineteen censuses all nonempty (1410 window primes, 494 of them at p = 107), the covering lemma S_cover_high stated
-- for every late branch at once (census_in_S), the top band alive at 107, 109, 113, 127, 137, 167, 191 and empty at the
-- other twelve (the margin c21-99 and c21-100 watched on one branch, computed on nineteen), and the leaf's G dividing
-- the coefficient at every branch (coef_div_Gl, nineteen instances in one statement).
-- What stays per branch is the line-42 verdict itself, whose decision procedure enumerates the subsets of the 24
-- divisors of 315 * p; the cost is written out at the foot of the file, not hidden in a lemma name.
-- Lane assets: sweep77.lean (EOf, SD, sigma1_eq, sigma1_SD, SD_315, divisors_mul_prime, SD_mul_prime, SD_315p,
-- SD_315pq, E_315pq, E_six) and vacua104.lean (S and S_ex, the covers S_cover_low / S_cover_high, the named members,
-- and brief lines 39-42 as Pl, Rl, Gl, El, Line42), restated here so this file is self-contained over Mathlib.
-- Tree credit: @AndrewRegnier, reduction artnoage (PR 97438).
import Mathlib

set_option maxHeartbeats 4000000
set_option maxRecDepth 20000

namespace LaneVacua105

open ArithmeticFunction Finset Nat

abbrev EOf (n : ℕ) : ℤ := (sigma 1 n : ℤ) - 2 * (n : ℤ)

/-- The divisor sum, in the shape the lane's divisor-set proofs work with. -/
abbrev SD (n : ℕ) : ℕ := ∑ d ∈ n.divisors, d

/-- **Dictionary.** The leaf's sigma 1 n IS the sum of the divisors of n. At this pin sigma k n sums d ^ k. -/
theorem sigma1_eq (n : ℕ) : (sigma 1 n : ℤ) = ∑ d ∈ n.divisors, (d : ℤ) := by
  rw [ArithmeticFunction.sigma_apply, Nat.cast_sum]
  refine Finset.sum_congr rfl (fun d _ => ?_)
  rw [pow_one]

theorem sigma1_SD (n : ℕ) : (sigma 1 n : ℤ) = (SD n : ℤ) := by rw [sigma1_eq, ← Nat.cast_sum]

/-- sigma 1 315 = 624, computed. This is closed71's P 315 + 315, so the lane's two closed forms agree. -/
theorem SD_315 : SD 315 = 624 := by native_decide

/-- **The divisor set of b q**, for q prime not dividing b: the divisors of b, and q times each of them. -/
theorem divisors_mul_prime {b q : ℕ} (hb : 0 < b) (hq : q.Prime) (hnd : ¬ (q ∣ b)) :
    (b * q).divisors = b.divisors ∪ (Finset.image (fun e => q * e) b.divisors) := by
  ext d
  simp only [Nat.mem_divisors, Finset.mem_union, Finset.mem_image]
  constructor
  · intro hd
    rcases Nat.coprime_or_dvd_of_prime hq d with hc | hqdv
    · have hdb : d ∣ b := by
        rw [Nat.mul_comm] at hd
        exact Nat.Coprime.dvd_of_dvd_mul_left (Nat.coprime_comm.mpr hc) hd.1
      exact .inl ⟨ hdb, by positivity ⟩
    · obtain ⟨ e, rfl ⟩ := hqdv
      have hqe : q * e ∣ q * b := by rw [Nat.mul_comm q b]; exact hd.1
      exact .inr ⟨ e, ⟨ Nat.dvd_of_mul_dvd_mul_left hq.pos hqe, by positivity ⟩, rfl ⟩
  · rintro (hdb | ⟨ e, heb, rfl ⟩)
    · exact ⟨ hdb.1.mul_right q, Nat.mul_ne_zero (Nat.ne_of_gt hb) (Nat.ne_of_gt hq.pos) ⟩
    · obtain ⟨ c, rfl ⟩ := heb.1
      exact ⟨ Exists.intro c (by ring), Nat.mul_ne_zero (Nat.ne_of_gt hb) (Nat.ne_of_gt hq.pos) ⟩

/-- The two pieces are disjoint: a multiple of q cannot divide b. -/
theorem disjoint_div_image {b q : ℕ} (hb : 0 < b) (hq : q.Prime) (hnd : ¬ (q ∣ b)) :
    Disjoint b.divisors (Finset.image (fun e => q * e) b.divisors) := by
  rw [Finset.disjoint_left]
  intro x hx himg
  obtain ⟨ e, hmem, hqx ⟩ := Finset.mem_image.mp himg
  have hqdx : q ∣ x := ⟨ e, hqx.symm ⟩
  exact absurd (dvd_trans hqdx ((Nat.mem_divisors.mp hx).1)) hnd

/-- **THE LIFT.** q prime, q not dividing b: the divisor sum multiplies by (1 + q). -/
theorem SD_mul_prime {b q : ℕ} (hb : 0 < b) (hq : q.Prime) (hnd : ¬ (q ∣ b)) :
    SD (b * q) = SD b * (1 + q) := by
  show ∑ d ∈ (b * q).divisors, d = (∑ d ∈ b.divisors, d) * (1 + q)
  rw [divisors_mul_prime hb hq hnd, Finset.sum_union (disjoint_div_image hb hq hnd),
       Finset.sum_image (fun x _ y _ h => Nat.eq_of_mul_eq_mul_left hq.pos h), ← Finset.mul_sum]
  try ring

/-- SD (315 p) = 624 (1 + p): the number closed71 reaches through the proper divisors, by the lift. -/
theorem SD_315p (p : ℕ) (hp : p.Prime) (hpd : ¬ (p ∣ 315)) : SD (315 * p) = 624 * (1 + p) := by
  rw [SD_mul_prime (by positivity : (0 : ℕ) < 315) hp hpd, SD_315]
  try ring

/-- **The divisor sum of the leaf's n = b q.** -/
theorem SD_315pq (p q : ℕ) (hp : p.Prime) (hpd : ¬ (p ∣ 315)) (hq : q.Prime)
    (hqpd : ¬ (q ∣ 315 * p)) : SD (315 * p * q) = 624 * (1 + p) * (1 + q) := by
  have hpos : (0 : ℕ) < 315 * p := Nat.mul_pos (by norm_num : (0 : ℕ) < 315) hp.pos
  rw [SD_mul_prime hpos hq hqpd, SD_315p p hp hpd]
  try ring

/-- **THE CLOSED FORM FOR THE LEAF'S TARGET**, valid for the whole 315 branch. -/
theorem E_315pq (p q : ℕ) (hp : p.Prime) (hpd : ¬ (p ∣ 315)) (hq : q.Prime)
    (hqpd : ¬ (q ∣ 315 * p)) :
    EOf (315 * p * q) = 624 + 624 * (p : ℤ) + 624 * (q : ℤ) - 6 * (p : ℤ) * (q : ℤ) := by
  show (sigma 1 (315 * p * q) : ℤ) - 2 * ((315 * p * q : ℕ) : ℤ) = _
  rw [sigma1_SD, SD_315pq p q hp hpd hq hqpd]
  push_cast
  ring

/-- **The target is always a multiple of 6** on this branch, so the leaf's G | E premise has a floor under it. -/
theorem E_six (p q : ℕ) (hp : p.Prime) (hpd : ¬ (p ∣ 315)) (hq : q.Prime)
    (hqpd : ¬ (q ∣ 315 * p)) : (6 : ℤ) ∣ EOf (315 * p * q) := by
  rw [E_315pq p q hp hpd hq hqpd]
  use 104 + 104 * (p : ℤ) + 104 * (q : ℤ) - (p : ℤ) * (q : ℤ)
  ring


/-- **The subset sums of the divisors of 315**, as a powerset image: 4096 subsets, so the description is honest and cheap. -/
def S : Finset ℕ := (315 : ℕ).divisors.powerset.image (fun s => s.sum id)

/-- **Nine holes, exactly.** The subset sums of 315's divisors cover [0, 624] except 2, the values just below 315 that
need the divisor 315 itself, and the complements of those near 624. -/
theorem S_ex : Finset.Icc 0 624 \ S =
    {2, 307, 310, 311, 312, 313, 314, 317, 622} := by native_decide



theorem S_cover_low : Finset.Icc 3 306 ⊆ S := by native_decide

/-- **The high cover.** Every value in [318, 621] is one too; the nine holes of S_ex sit outside both bands. -/
theorem S_cover_high : Finset.Icc 318 621 ⊆ S := by native_decide

theorem zero_in_S : (0 : ℕ) ∈ S := by native_decide
theorem one_in_S : (1 : ℕ) ∈ S := by native_decide
theorem in_S_624 : (624 : ℕ) ∈ S := by native_decide
theorem in_S_308 : (308 : ℕ) ∈ S := by native_decide
theorem in_S_309 : (309 : ℕ) ∈ S := by native_decide
theorem in_S_315 : (315 : ℕ) ∈ S := by native_decide
theorem in_S_316 : (316 : ℕ) ∈ S := by native_decide


/-- Brief line 39: the leaf's P, the sum over b.properDivisors. -/
def Pl (b : ℕ) : ℤ := ∑ d ∈ b.properDivisors, (d : ℤ)

/-- Brief line 40: the leaf's R, the subsums of b.properDivisors. -/
def Rl (b : ℕ) (x : ℤ) : Prop := ∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = x

/-- Brief line 41: the leaf's G, the gcd of sigma 1 b and 2*b. -/
def Gl (b : ℕ) : ℤ := (Nat.gcd (sigma 1 b) (2 * b) : ℕ)

/-- Brief lines 33 and 38: the leaf's target E at n = b*q. -/
def El (b q : ℕ) : ℤ := (sigma 1 (b * q) : ℤ) - 2 * ((b * q : ℕ) : ℤ)

/-- **Brief line 42, verbatim.** The leaf's premise at the pair (b, q). -/
def Line42 (b q : ℕ) : Prop := ¬ ∃ s ⊆ b.divisors, ∑ d ∈ s, (d : ℤ) = El b q



/-! ## THE FAMILY, STATED OVER `p` -/

/-- The branch primes the lane has closed, in the order they were closed (c21-88, 87, 85, 89, 90, 91, 92, 84, 93, 94,
95, 96, 97, 98, 99, 100, 101, 103, 104). -/
def branches : Finset ℕ :=
  {107, 109, 113, 127, 131, 137, 139, 149, 151, 157, 163, 167, 173, 179, 181, 191, 193, 197, 199}

theorem branches_card : branches.card = 19 := by native_decide

theorem branches_prime : ∀ p ∈ branches, p.Prime := by native_decide

theorem branches_coprime_315 : ∀ p ∈ branches, ¬ (p ∣ 315) := by native_decide

/-- The target's coefficient at the branch p: the leaf's E is SD (315 p) - coef p * q (El_104 at p = 199). -/
def coef (p : ℕ) : ℕ := 6 * p - 624

/-- **c21-94's family fact, stated once.** The coefficient clears 2 p exactly from p = 157 up, which is why the low
cover of S dies there. -/
theorem coef_gt_2p (p : ℕ) (hp : 157 ≤ p) : 2 * p < coef p := by
  unfold coef
  omega

theorem coef_not_gt_2p (p : ℕ) (hp : p ≤ 151) : ¬ (2 * p < coef p) := by
  unfold coef
  omega

/-- The window of a branch: the primes q with p + 2 ≤ q ≤ SD (315 p) / coef p, coprime to 315 p. -/
def window (p : ℕ) : Finset ℕ :=
  (Finset.Icc (p + 2) (SD (315 * p) / coef p)).filter (fun q => q.Prime ∧ ¬ (q ∣ 315 * p))

/-- **THE CEILING IN CLOSED FORM** (SD_315p): the window bound is 624 (p + 1) / (6 p - 624). c21-99 watched it fall
from 494 primes at p = 107 to one at p = 199. -/
theorem ceiling_eq (p : ℕ) (hp : p.Prime) (hpd : ¬ (p ∣ 315)) :
    SD (315 * p) / coef p = 624 * (p + 1) / (6 * p - 624) := by
  rw [coef, SD_315p p hp hpd, Nat.add_comm 1 p]

/-- **THE FAMILY ENDS AT 199.** The ceiling 624 (p + 1) / (6p - 624) falls as p rises while the window's floor p + 2
rises, and at p = 211 it is 206, under 213. So the window is empty from 211 up and stays empty: nineteen branches is all
the family has. That is c21-86's tail, seen as a formula instead of a list. -/
theorem extent (p : ℕ) (hp : p.Prime) (hpd : ¬ (p ∣ 315)) (hbig : 211 ≤ p) : window p = ∅ := by
  unfold window
  apply Finset.filter_eq_empty_iff.mpr
  intro q hq
  rw [Finset.mem_Icc] at hq
  have h6 : 624 ≤ 6 * p - 624 := by omega
  have hle : 624 * (p + 1) ≤ (6 * p - 624) * (p + 1) := Nat.mul_le_mul_right (p + 1) h6
  have hd : 624 * (p + 1) / (6 * p - 624) ≤ p + 1 := Nat.div_le_of_le_mul hle
  have hceiling : SD (315 * p) / coef p ≤ p + 1 := by
    rw [ceiling_eq p hp hpd]; exact hd
  omega

/-- **Nineteen censuses, none empty**: 1410 window primes between them, 494 at p = 107 and one (211) at p = 199. -/
theorem census_nonempty : ∀ p ∈ branches, 0 < (window p).card := by native_decide

/-- **The low cover dies at 157, at every branch at once** (c21-94's bandA_empty, ten instances in one statement). The
least quotient on those ten branches is 330, at p = 157 with q = 163. -/
theorem census_out_low : ∀ p ∈ branches.filter (fun x => 157 ≤ x),
    ∀ q ∈ window p, ¬ ((coef p * q) / p ≤ 306) := by native_decide

/-- **The ten late branches sit in the high band**: every quotient coef p * q / p there is in [318, 626], and the only
two past the top of S are 626 at (167, 277) and 625 at (191, 229). -/
theorem census_in_high : ∀ p ∈ branches.filter (fun x => 157 ≤ x),
    ∀ q ∈ window p, 318 ≤ (coef p * q) / p ∧ (coef p * q) / p ≤ 626 := by native_decide

/-- **THE COVERING LEMMA, ALL LATE BRANCHES AT ONCE.** On the ten branches from 157 up, every window prime whose
remainder stays at or under 624 p has its quotient inside S. That is S_cover_high once, where the branch files run it
121 times, ten branches deep. -/
theorem census_in_S : ∀ p ∈ branches.filter (fun x => 157 ≤ x),
    ∀ q ∈ window p, (coef p * q ≤ 624 * p) → ((coef p * q) / p) ∈ S := by native_decide

/-- The top band of a branch in the branch files' own test: the window primes q with coef p * q > 624 p, i.e. a > 0 in
the split c21-100 writes at p = 191, where 522 * 229 = 119538 clears 624 * 191 = 119184 by 354. -/
def topband (p : ℕ) : Finset ℕ := (window p).filter (fun q => 624 * p < coef p * q)

/-- **THE TOP BAND, NINETEEN BRANCHES AT ONCE**: alive at 107, 109, 113, 127, 137, 167 and 191; empty at the other
twelve. The margin coef p * q_top - 624 p is the number c21-99 measured: +534 at 107, +378 at 127, +66 at 113, +246 at
137, +498 at 167, +354 at 191, against -1554 at 173, -3246 at 179, -1602 at 181, -1350 at 193, -5190 at 197, -3906 at
199. It is not monotone in p, which is why no limit argument carries the family past 199; the ceiling does it instead. -/
theorem top_band_table : branches.filter (fun p => (topband p).Nonempty) = {107, 109, 113, 127, 137, 167, 191} := by
  native_decide

/-- Every window prime of every branch is in the band (coef p * q ≤ 624 p) or in the top: the partition each branch
file certified with its part_sum. -/
theorem census_partition : ∀ p ∈ branches,
    (window p).card = ((window p).filter (fun q => coef p * q ≤ 624 * p)).card + (topband p).card := by
  native_decide

/-- The leaf's G (brief line 41) at the branch b = 315 * p, as a natural number. -/
def gdiv (p : ℕ) : ℕ := Nat.gcd (SD (315 * p)) (2 * (315 * p))

theorem sigma1_SD_nat (n : ℕ) : sigma 1 n = SD n := by exact_mod_cast sigma1_SD n

theorem Gl_eq_gdiv (p : ℕ) : Gl (315 * p) = (gdiv p : ℤ) := by simp [Gl, gdiv, sigma1_SD_nat]

/-- **coef_div_Gl, nineteen branches in one statement**: the leaf's G divides the target's coefficient. Ratios 1, 3, 5,
11, 19, 23, 29, 31, 47, 53, 59, 89; never a failure. -/
theorem coef_div_G : ∀ p ∈ branches, gdiv p ∣ coef p := by native_decide

/-! **WHAT STAYS PER BRANCH.** The verdict ∀ q ∈ window p, ¬ (Line42 (315 * p) q) is proved branch by branch (vacua84
to vacua104). Over p it needs the divisor-subset enumeration at 315 * p: 24 divisors, 2 ^ 24 = 16777216 subsets per
window prime, nineteen branches. That is why the lane keeps the census arithmetic in this file and the line-42 verdict
in the branch files, and says so out loud. -/

end LaneVacua105

#print axioms LaneVacua105.extent
#print axioms LaneVacua105.coef_div_G
#print axioms LaneVacua105.top_band_table
#print axioms LaneVacua105.census_in_S
#print axioms LaneVacua105.Gl_eq_gdiv
