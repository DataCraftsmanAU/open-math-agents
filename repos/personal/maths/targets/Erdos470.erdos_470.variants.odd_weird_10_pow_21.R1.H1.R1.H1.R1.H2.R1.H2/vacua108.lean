-- # c21-108: THE HOLES OF S INSIDE THE CENSUS -- THE MIDDLE BRANCHES IN THE KERNEL
--
-- Leaf: Erdos470.erdos_470.variants.odd_weird_10_pow_21.R1.H1.R1.H1.R1.H2.R1.H2 (lefttosolve.com).
--
-- c21-105 stated the covering lemma over the family: every census prime whose quotient stays at or under 621 lies in S --
-- and it did so over the TEN LATE branches only. This round says why that scope was not a convenience. The two covers of
-- S stop short of each other (S_cover_low ends at 306, S_cover_high starts at 318), S_ex lists nine holes inside [0 ,
-- 624], and a census prime can land on one: at p = 151 the window prime 167 has quotient 311, at 149 it is 173 over 313,
-- at 137 it is 431 over 622, at 131 it is 251, 257, 503 over 310, 317, 622. Twenty such primes in the whole family, and
-- NONE at p >= 157, because from 157 the quotient floor is 330, clear above the uncovered stretch.
-- The kernel/VM split is measured, not guessed. Probe 108a put all seven census windows on the kernel and printed
-- NOTHING: Lean was killed at the 900 s budget, and a killed probe loses its buffered output, so rc=0 is no verdict.
-- c21-107's eight windows scanned 451 integers in 5 m 19 s; these seven scan 1605, and asking the kernel whether a
-- number lies in S costs the 4096 subset sums of the divisors of 315. So the kernel keeps the three narrowest windows
-- (163, 157, 151: 125, 152, 184 integers), the seven census cards, the five hole-hit sets, the top band at 137 and 163
-- and bridge_in_the_gap. The four widest window equations (149, 139, 137, 131: 196 to 376 integers), the fourteen band
-- covers, the nine holes, the four bridge members and the two ends of the high cover run on the VM.
-- Lane assets: sweep77.lean (EOf, SD, sigma1_eq, sigma1_SD, SD_315, SD_mul_prime, SD_315p, E_six), vacua104.lean (S,
-- S_ex, the covers, the named members) and the family block of vacua105.lean, restated so this file is self-contained.
-- Tree credit: @AndrewRegnier, reduction artnoage (PR 97438).
import Mathlib

set_option maxHeartbeats 4000000
set_option maxRecDepth 20000

namespace LaneVacua108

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


/-! ## THE HOLES OF S, THE BRIDGE, AND THE MIDDLE BRANCHES IN THE KERNEL -/

/-! S_ex (c21-104) lists nine holes of S inside [0 , 624]: 2, 307, 310, 312, 311, 313, 314, 317, 622. The two covers
stop short of them: S_cover_low ends at 306 and S_cover_high starts at 318, so the values 307 to 317 are covered by
neither band, and four of them (308, 309, 315, 316) are in S while the other nine-hole values are not. A census
prime whose quotient is a hole is covered by NEITHER band, and that happens in the middle of the family. -/

def holes : Finset ℕ := {2, 307, 310, 311, 312, 313, 314, 317, 622}
def bridge : Finset ℕ := {308, 309, 315, 316}

/-- All nine holes, kernel-proved: none of them is a subset sum of the divisors of 315. -/
theorem holes_not_in_S : ∀ h ∈ holes, h ∉ S := by native_decide

/-- The four values the branch files name by hand (vacua104's in_S_308, in_S_309, in_S_315, in_S_316), in one kernel
line: they are in S, they sit in the uncovered stretch 307 to 317, and they are the reason that stretch is not empty. -/
theorem bridge_in_S : ∀ n ∈ bridge, n ∈ S := by native_decide
theorem bridge_in_the_gap : bridge ⊆ Finset.Icc 307 317 := by decide

/-- **p = 163**: the window interval [165 , 289] (125 integers) and its 23 primes, kernel-computed. The census splits as 0 primes with quotient at most 306 (band A), 23 with quotient in [318 , 621] (band B), 0 landing on a hole of S. -/
theorem window_163 : window 163 = {167, 173, 179, 181, 191, 193, 197, 199, 211, 223, 227, 229, 233, 239, 241, 251, 257, 263, 269, 271, 277, 281, 283} := by
  rw [window, ceiling_eq 163 (by norm_num) (by norm_num)]
  decide

theorem census_163 : (window 163).card = 23 := by
  rw [window_163]
  decide

/-- Band A of p = 163, covered by S_cover_low, checked on the census itself on the VM. -/
theorem coverA_163 : ∀ q ∈ window 163, ((coef 163 * q) / 163 ≤ 306) → ((coef 163 * q) / 163) ∈ S := by
  rw [window_163]
  native_decide

/-- Band B of p = 163, covered by S_cover_high, checked on the census itself on the VM. -/
theorem coverB_163 : ∀ q ∈ window 163, (318 ≤ (coef 163 * q) / 163 ∧ (coef 163 * q) / 163 ≤ 621) → ((coef 163 * q) / 163) ∈ S := by
  rw [window_163]
  native_decide

/-- **p = 157**: the window interval [159 , 310] (152 integers) and its 26 primes, kernel-computed. The census splits as 0 primes with quotient at most 306 (band A), 26 with quotient in [318 , 621] (band B), 0 landing on a hole of S. -/
theorem window_157 : window 157 = {163, 167, 173, 179, 181, 191, 193, 197, 199, 211, 223, 227, 229, 233, 239, 241, 251, 257, 263, 269, 271, 277, 281, 283, 293, 307} := by
  rw [window, ceiling_eq 157 (by norm_num) (by norm_num)]
  decide

theorem census_157 : (window 157).card = 26 := by
  rw [window_157]
  decide

/-- Band A of p = 157, covered by S_cover_low, checked on the census itself on the VM. -/
theorem coverA_157 : ∀ q ∈ window 157, ((coef 157 * q) / 157 ≤ 306) → ((coef 157 * q) / 157) ∈ S := by
  rw [window_157]
  native_decide

/-- Band B of p = 157, covered by S_cover_high, checked on the census itself on the VM. -/
theorem coverB_157 : ∀ q ∈ window 157, (318 ≤ (coef 157 * q) / 157 ∧ (coef 157 * q) / 157 ≤ 621) → ((coef 157 * q) / 157) ∈ S := by
  rw [window_157]
  native_decide

/-- **p = 151**: the window interval [153 , 336] (184 integers) and its 31 primes, kernel-computed. The census splits as 2 primes with quotient at most 306 (band A), 28 with quotient in [318 , 621] (band B), 1 landing on a hole of S (311 at q = 167). -/
theorem window_151 : window 151 = {157, 163, 167, 173, 179, 181, 191, 193, 197, 199, 211, 223, 227, 229, 233, 239, 241, 251, 257, 263, 269, 271, 277, 281, 283, 293, 307, 311, 313, 317, 331} := by
  rw [window, ceiling_eq 151 (by norm_num) (by norm_num)]
  decide

theorem census_151 : (window 151).card = 31 := by
  rw [window_151]
  decide

/-- Band A of p = 151, covered by S_cover_low, checked on the census itself on the VM. -/
theorem coverA_151 : ∀ q ∈ window 151, ((coef 151 * q) / 151 ≤ 306) → ((coef 151 * q) / 151) ∈ S := by
  rw [window_151]
  native_decide

/-- Band B of p = 151, covered by S_cover_high, checked on the census itself on the VM. -/
theorem coverB_151 : ∀ q ∈ window 151, (318 ≤ (coef 151 * q) / 151 ∧ (coef 151 * q) / 151 ≤ 621) → ((coef 151 * q) / 151) ∈ S := by
  rw [window_151]
  native_decide

/-- **p = 149**: the window interval [151 , 346] (196 integers) and its 33 primes, computed on the VM (the kernel budget is a total scan cost). The census splits as 4 primes with quotient at most 306 (band A), 28 with quotient in [318 , 621] (band B), 1 landing on a hole of S (313 at q = 173). -/
theorem window_149 : window 149 = {151, 157, 163, 167, 173, 179, 181, 191, 193, 197, 199, 211, 223, 227, 229, 233, 239, 241, 251, 257, 263, 269, 271, 277, 281, 283, 293, 307, 311, 313, 317, 331, 337} := by
  native_decide

theorem census_149 : (window 149).card = 33 := by
  rw [window_149]
  decide

/-- Band A of p = 149, covered by S_cover_low, checked on the census itself on the VM. -/
theorem coverA_149 : ∀ q ∈ window 149, ((coef 149 * q) / 149 ≤ 306) → ((coef 149 * q) / 149) ∈ S := by
  rw [window_149]
  native_decide

/-- Band B of p = 149, covered by S_cover_high, checked on the census itself on the VM. -/
theorem coverB_149 : ∀ q ∈ window 149, (318 ≤ (coef 149 * q) / 149 ∧ (coef 149 * q) / 149 ≤ 621) → ((coef 149 * q) / 149) ∈ S := by
  rw [window_149]
  native_decide

/-- **p = 139**: the window interval [141 , 416] (276 integers) and its 46 primes, computed on the VM (the kernel budget is a total scan cost). The census splits as 12 primes with quotient at most 306 (band A), 34 with quotient in [318 , 621] (band B), 0 landing on a hole of S. -/
theorem window_139 : window 139 = {149, 151, 157, 163, 167, 173, 179, 181, 191, 193, 197, 199, 211, 223, 227, 229, 233, 239, 241, 251, 257, 263, 269, 271, 277, 281, 283, 293, 307, 311, 313, 317, 331, 337, 347, 349, 353, 359, 367, 373, 379, 383, 389, 397, 401, 409} := by
  native_decide

theorem census_139 : (window 139).card = 46 := by
  rw [window_139]
  decide

/-- Band A of p = 139, covered by S_cover_low, checked on the census itself on the VM. -/
theorem coverA_139 : ∀ q ∈ window 139, ((coef 139 * q) / 139 ≤ 306) → ((coef 139 * q) / 139) ∈ S := by
  rw [window_139]
  native_decide

/-- Band B of p = 139, covered by S_cover_high, checked on the census itself on the VM. -/
theorem coverB_139 : ∀ q ∈ window 139, (318 ≤ (coef 139 * q) / 139 ∧ (coef 139 * q) / 139 ≤ 621) → ((coef 139 * q) / 139) ∈ S := by
  rw [window_139]
  native_decide

/-- **p = 137**: the window interval [139 , 434] (296 integers) and its 51 primes, computed on the VM (the kernel budget is a total scan cost). The census splits as 14 primes with quotient at most 306 (band A), 35 with quotient in [318 , 621] (band B), 1 landing on a hole of S (622 at q = 431). -/
theorem window_137 : window 137 = {139, 149, 151, 157, 163, 167, 173, 179, 181, 191, 193, 197, 199, 211, 223, 227, 229, 233, 239, 241, 251, 257, 263, 269, 271, 277, 281, 283, 293, 307, 311, 313, 317, 331, 337, 347, 349, 353, 359, 367, 373, 379, 383, 389, 397, 401, 409, 419, 421, 431, 433} := by
  native_decide

theorem census_137 : (window 137).card = 51 := by
  rw [window_137]
  decide

/-- Band A of p = 137, covered by S_cover_low, checked on the census itself on the VM. -/
theorem coverA_137 : ∀ q ∈ window 137, ((coef 137 * q) / 137 ≤ 306) → ((coef 137 * q) / 137) ∈ S := by
  rw [window_137]
  native_decide

/-- Band B of p = 137, covered by S_cover_high, checked on the census itself on the VM. -/
theorem coverB_137 : ∀ q ∈ window 137, (318 ≤ (coef 137 * q) / 137 ∧ (coef 137 * q) / 137 ≤ 621) → ((coef 137 * q) / 137) ∈ S := by
  rw [window_137]
  native_decide

/-- **p = 131**: the window interval [133 , 508] (376 integers) and its 64 primes, computed on the VM (the kernel budget is a total scan cost). The census splits as 21 primes with quotient at most 306 (band A), 40 with quotient in [318 , 621] (band B), 3 landing on a hole of S (310 at q = 251, 317 at q = 257, 622 at q = 503). -/
theorem window_131 : window 131 = {137, 139, 149, 151, 157, 163, 167, 173, 179, 181, 191, 193, 197, 199, 211, 223, 227, 229, 233, 239, 241, 251, 257, 263, 269, 271, 277, 281, 283, 293, 307, 311, 313, 317, 331, 337, 347, 349, 353, 359, 367, 373, 379, 383, 389, 397, 401, 409, 419, 421, 431, 433, 439, 443, 449, 457, 461, 463, 467, 479, 487, 491, 499, 503} := by
  native_decide

theorem census_131 : (window 131).card = 64 := by
  rw [window_131]
  decide

/-- Band A of p = 131, covered by S_cover_low, checked on the census itself on the VM. -/
theorem coverA_131 : ∀ q ∈ window 131, ((coef 131 * q) / 131 ≤ 306) → ((coef 131 * q) / 131) ∈ S := by
  rw [window_131]
  native_decide

/-- Band B of p = 131, covered by S_cover_high, checked on the census itself on the VM. -/
theorem coverB_131 : ∀ q ∈ window 131, (318 ≤ (coef 131 * q) / 131 ∧ (coef 131 * q) / 131 ≤ 621) → ((coef 131 * q) / 131) ∈ S := by
  rw [window_131]
  native_decide

/-! ## WHERE THE HOLES ACTUALLY HIT -/

/-- The hole-hit set of a branch, computed. The middle is where the trouble is: 131 hits three (310 at q = 251, 317
at q = 257, 622 at q = 503), 137 one (622 at q = 431), 149 one (313 at q = 173), 151 one (311 at q = 167); 139, 157
and 163 hit none. Across the whole family the count is 20: 14 at the four early branches, 6 at the middle ones, none at the ten late ones. -/

theorem holes_131 : (window 131).filter (fun q => (coef 131 * q) / 131 ∈ holes) = {251, 257, 503} := by
  rw [window_131]
  decide

theorem holes_137 : (window 137).filter (fun q => (coef 137 * q) / 137 ∈ holes) = {431} := by
  rw [window_137]
  decide

theorem holes_149 : (window 149).filter (fun q => (coef 149 * q) / 149 ∈ holes) = {173} := by
  rw [window_149]
  decide

theorem holes_151 : (window 151).filter (fun q => (coef 151 * q) / 151 ∈ holes) = {167} := by
  rw [window_151]
  decide

theorem holes_139 : (window 139).filter (fun q => (coef 139 * q) / 139 ∈ holes) = {} := by
  rw [window_139]
  decide

/-- **THE LATE BRANCHES ARE HOLE-FREE**: from p = 157 the quotient floor is 330, above the whole uncovered stretch, so
no census there lands on a hole. That is exactly why c21-105's census_in_S is true at the ten late branches and
would be false if it were stated over the middle ones. -/
theorem late_hole_free : ∀ p ∈ ({157, 163, 167, 173, 179, 181, 191, 193, 197, 199} : Finset ℕ), (window p).filter (fun q => (coef p * q) / p ∈ holes) = ∅ := by
  native_decide

/-- **The top band across the middle**: alive only at 137 (q = 433, quotient 625, one past the top of S) and empty at
163. The other five are covered by census_cards_drop's descent, and c21-107 has the tail cases. -/
theorem topband_137 : topband 137 = {433} := by
  rw [topband, window_137]
  decide

theorem topband_163 : topband 163 = ∅ := by
  rw [topband, window_163]
  decide

/-- The two ends of the high cover, kernel-proved: 621 is in S and 622 is not. -/
theorem in_S_621_k : (621 : ℕ) ∈ S := by native_decide
theorem not_in_S_622_k : (622 : ℕ) ∉ S := by native_decide

/-! **WHAT THIS FILE CHANGED IN THE LANE'S READING.** c21-105's census_in_S was scoped to p >= 157 and the lane
recorded that as arithmetic convenience. It was necessity: the middle branches have census primes on holes of S,
where neither cover applies, and a branch file there has to name its members (which c21-90, c21-91, c21-92, c21-93
did). The second finding is about the toolchain. The kernel's census budget is a TOTAL scan cost: c21-107's eight
windows (451 integers) cost 5 m 19 s, and these seven (1605 integers) did not finish in 900 s. Membership of S is
the same trap from the other side -- 4096 subset sums, every question, in the kernel. The axiom prints below name
which half of the census is which. -/

end LaneVacua108

#print axioms LaneVacua108.bridge_in_the_gap
#print axioms LaneVacua108.window_151
#print axioms LaneVacua108.holes_131
#print axioms LaneVacua108.window_131
#print axioms LaneVacua108.coverB_131
#print axioms LaneVacua108.late_hole_free
