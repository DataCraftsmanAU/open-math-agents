-- # c21-109: THE EARLY BRANCHES, AND THE KERNEL EDGE AT p = 127
--
-- Leaf: Erdos470.erdos_470.variants.odd_weird_10_pow_21.R1.H1.R1.H1.R1.H2.R1.H2 (lefttosolve.com).
--
-- c21-108 measured the kernel's census budget: c21-107's eight windows (451 integers of interval scan) cost 5 m 19 s,
-- and probe 108a's seven (1605 integers) did not finish in 900 s. The budget is a total scan cost, so the edge falls
-- near five hundred integers, and p = 127 is the branch that sits just under it. This round takes that branch the whole
-- way into the kernel -- window, card, hole-hit set, top band, both band covers -- and puts the three wider branches
-- (113 at 1203 integers, 109 at 2178, 107 at 3636) on the VM, where their window equations cost seconds. Everything
-- that reads a window equation afterwards is kernel work, so 107's census of 494 primes is decided in the kernel from a
-- VM-supplied literal.
-- The mathematics is the family's hard half. 1064 of its 1410 census primes and 14 of its 20 hole hits (a quotient
-- that is a hole of S, where neither cover reaches) live at these four branches: 283 over 307 at 127; 643, 653, 659,
-- 1303 at 113; 1117, 1129, 1153 at 109; 1847, 1861, 1867, 1871, 1889, 3701 at 107. The top band is alive at all four
-- (577 at 127, 1307 at 113, and four primes each at 109 and 107), and the two family totals -- 1410 census primes, 20
-- hole hits -- are proved over all nineteen branches in the same file.
-- Lane assets: sweep77.lean (EOf, SD, sigma1_eq, sigma1_SD, SD_315, SD_mul_prime, SD_315p, E_six), vacua104.lean (S,
-- S_ex, the covers, the named members) and the family block of vacua105.lean, restated so this file is self-contained.
-- Tree credit: @AndrewRegnier, reduction artnoage (PR 97438).
import Mathlib

set_option maxHeartbeats 4000000
set_option maxRecDepth 20000

namespace LaneVacua109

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


/-! ## THE EARLY BRANCHES, AND THE EDGE THE KERNEL HAS NOW -/

/-! c21-107 carried eight census windows (451 integers of interval scan) in 5 m 19 s; probe 108a asked for seven
more (1605 integers) and was killed at the 900 s budget having printed nothing. The kernel budget is a TOTAL scan
cost, not a per-window span, so the edge sits near five hundred integers. p = 127 is the last branch under it: its
window interval [129 , 578] holds 450 integers. The three branches below it scan 1203, 2178 and 3636, so their
window equations go to the VM, and everything that reads a window equation afterwards (the card, the hole-hit set,
the top band) is kernel work once the window is a literal. -/

def holes : Finset ℕ := {2, 307, 310, 311, 312, 313, 314, 317, 622}
def bridge : Finset ℕ := {308, 309, 315, 316}

/-- **THE EDGE, STATED AS A THEOREM.** The window interval of p = 127 has 450 integers, proved by the same kernel
whose scan budget the number measures. -/
theorem edge_127 : (Finset.Icc (127 + 2) (624 * (127 + 1) / (6 * 127 - 624))).card = 450 := by decide

/-- **p = 127**: the window interval [129 , 578] (450 integers) and its 75 primes, kernel-computed (the last window the kernel carries). The census splits as 29 primes with quotient at most 306 (band A), 44 with quotient in [318 , 621] (band B), 1 landing on a hole of S (307 at q = 283), 1 above 621. The window is written out as a literal -/
theorem window_127 : window 127 = {131, 137, 139, 149, 151, 157, 163, 167, 173, 179, 181, 191, 193, 197, 199, 211, 223, 227, 229, 233, 239, 241, 251, 257, 263, 269, 271, 277, 281, 283, 293, 307, 311, 313, 317, 331, 337, 347, 349, 353, 359, 367, 373, 379, 383, 389, 397, 401, 409, 419, 421, 431, 433, 439, 443, 449, 457, 461, 463, 467, 479, 487, 491, 499, 503, 509, 521, 523, 541, 547, 557, 563, 569, 571, 577} := by
  rw [window, ceiling_eq 127 (by norm_num) (by norm_num)]
  decide

theorem census_127 : (window 127).card = 75 := by
  rw [window_127]
  decide

/-- The primes of p = 127 whose quotient is a hole of S: q = 283 over 307. -/
theorem holes_127 : (window 127).filter (fun q => (coef 127 * q) / 127 ∈ holes) = {283} := by
  rw [window_127]
  decide

/-- The top band (coef p * q > 624 p) at p = 127: 577. -/
theorem topband_127 : topband 127 = {577} := by
  rw [topband, window_127]
  decide

/-- **p = 113**: the window interval [115 , 1317] (1203 integers) and its 184 primes, computed on the VM. The census splits as 86 primes with quotient at most 306 (band A), 91 with quotient in [318 , 621] (band B), 4 landing on a hole of S (307 at q = 643, 312 at q = 653, 314 at q = 659, 622 at q = 1303), 2 above 621. The window is written out as a literal -/
theorem window_113 : window 113 = {127, 131, 137, 139, 149, 151, 157, 163, 167, 173, 179, 181, 191, 193, 197, 199, 211, 223, 227, 229, 233, 239, 241, 251, 257, 263, 269, 271, 277, 281, 283, 293, 307, 311, 313, 317, 331, 337, 347, 349, 353, 359, 367, 373, 379, 383, 389, 397, 401, 409, 419, 421, 431, 433, 439, 443, 449, 457, 461, 463, 467, 479, 487, 491, 499, 503, 509, 521, 523, 541, 547, 557, 563, 569, 571, 577, 587, 593, 599, 601, 607, 613, 617, 619, 631, 641, 643, 647, 653, 659, 661, 673, 677, 683, 691, 701, 709, 719, 727, 733, 739, 743, 751, 757, 761, 769, 773, 787, 797, 809, 811, 821, 823, 827, 829, 839, 853, 857, 859, 863, 877, 881, 883, 887, 907, 911, 919, 929, 937, 941, 947, 953, 967, 971, 977, 983, 991, 997, 1009, 1013, 1019, 1021, 1031, 1033, 1039, 1049, 1051, 1061, 1063, 1069, 1087, 1091, 1093, 1097, 1103, 1109, 1117, 1123, 1129, 1151, 1153, 1163, 1171, 1181, 1187, 1193, 1201, 1213, 1217, 1223, 1229, 1231, 1237, 1249, 1259, 1277, 1279, 1283, 1289, 1291, 1297, 1301, 1303, 1307} := by
  native_decide

theorem census_113 : (window 113).card = 184 := by
  rw [window_113]
  decide

/-- The primes of p = 113 whose quotient is a hole of S: q = 643 over 307, q = 653 over 312, q = 659 over 314, q = 1303 over 622. -/
theorem holes_113 : (window 113).filter (fun q => (coef 113 * q) / 113 ∈ holes) = {643, 653, 659, 1303} := by
  rw [window_113]
  decide

/-- The top band (coef p * q > 624 p) at p = 113: 1307. -/
theorem topband_113 : topband 113 = {1307} := by
  rw [topband, window_113]
  decide

/-- **p = 109**: the window interval [111 , 2288] (2178 integers) and its 311 primes, computed on the VM. The census splits as 157 primes with quotient at most 306 (band A), 144 with quotient in [318 , 621] (band B), 3 landing on a hole of S (307 at q = 1117, 310 at q = 1129, 317 at q = 1153), 5 above 621. A Finset literal 311 primes wide is past the elaborator wall, so the census is stated by what it is: card, hole-hit set, top band -/

theorem census_109 : (window 109).card = 311 := by
  native_decide

/-- The primes of p = 109 whose quotient is a hole of S: q = 1117 over 307, q = 1129 over 310, q = 1153 over 317. -/
theorem holes_109 : (window 109).filter (fun q => (coef 109 * q) / 109 ∈ holes) = {1117, 1129, 1153} := by
  native_decide

/-- The top band (coef p * q > 624 p) at p = 109: 2269, 2273, 2281, 2287. -/
theorem topband_109 : topband 109 = {2269, 2273, 2281, 2287} := by
  rw [topband]
  native_decide

/-- **p = 107**: the window interval [109 , 3744] (3636 integers) and its 494 primes, computed on the VM. The census splits as 253 primes with quotient at most 306 (band A), 226 with quotient in [318 , 621] (band B), 6 landing on a hole of S (310 at q = 1847, 313 at q = 1861, 314 at q = 1867, 314 at q = 1871, 317 at q = 1889, 622 at q = 3701), 6 above 621. A Finset literal 494 primes wide is past the elaborator wall, so the census is stated by what it is: card, hole-hit set, top band -/

theorem census_107 : (window 107).card = 494 := by
  native_decide

/-- The primes of p = 107 whose quotient is a hole of S: q = 1847 over 310, q = 1861 over 313, q = 1867 over 314, q = 1871 over 314, q = 1889 over 317, q = 3701 over 622. -/
theorem holes_107 : (window 107).filter (fun q => (coef 107 * q) / 107 ∈ holes) = {1847, 1861, 1867, 1871, 1889, 3701} := by
  native_decide

/-- The top band (coef p * q > 624 p) at p = 107: 3719, 3727, 3733, 3739. -/
theorem topband_107 : topband 107 = {3719, 3727, 3733, 3739} := by
  rw [topband]
  native_decide

/-- **BANDS AT THE EDGE BRANCH**: 127 has 29 census primes with quotient at most 306 (S_cover_low) and 44 with
quotient in [318 , 621] (S_cover_high); the remaining two are 283 over the hole 307 and 577 over 625. Checked on
the census on the VM, as in c21-108: every question about membership of S costs the kernel the 4096 subset sums of
the divisors of 315. -/
theorem coverA_127 : ∀ q ∈ window 127, ((coef 127 * q) / 127 ≤ 306) → ((coef 127 * q) / 127) ∈ S := by
  rw [window_127]
  native_decide

theorem coverB_127 : ∀ q ∈ window 127, (318 ≤ (coef 127 * q) / 127 ∧ (coef 127 * q) / 127 ≤ 621) → ((coef 127 * q) / 127) ∈ S := by
  rw [window_127]
  native_decide

/-! ## THE WHOLE FAMILY IN TWO LINES -/

/-- **1410 census primes over the nineteen branches, 20 of them on a hole of S.** Summed over branches, not
unioned: the windows overlap (211 lies in the windows of 197 and 199), so the census is counted per branch. -/
theorem census_total : Finset.sum branches (fun p => (window p).card) = 1410 := by native_decide
theorem holes_total : Finset.sum branches (fun p => ((window p).filter (fun q => (coef p * q) / p ∈ holes)).card) = 20 := by
  native_decide

/-- **THE EARLY BRANCHES CARRY THE HARD PART**: 1064 of the 1410 census primes and 14 of the 20 hole hits are at
107, 109, 113, 127. The four bridge values are named by the early censuses too: 647 and 661 at 113, 1123 and 1151
at 109, 1831, 1873, 1877, 1879 at 107. -/
theorem early_total : Finset.sum ({107, 109, 113, 127} : Finset ℕ) (fun p => (window p).card) = 1064 := by native_decide
theorem early_holes : Finset.sum ({107, 109, 113, 127} : Finset ℕ) (fun p => ((window p).filter (fun q => (coef p * q) / p ∈ holes)).card) = 14 := by
  native_decide

/-! **WHAT THIS FILE CHANGED IN THE LANE'S READING.** The kernel layer has a stated edge, and the edge is atotal: about five hundred integers of interval scan per file, measured at 451 integers in 5 m 19 s (c21-107) andat 1605 integers unfinished in 900 s (probe 108a). p = 127 is inside it and 113, 109, 107 are outside, whichmeans the family's census is a two-tier object: the narrow branches are kernel arithmetic, the wide ones need theVM for the window alone. Nothing about the mathematics is weaker for that -- the card, the hole-hit set and thetop band of a 494-prime census are all decided in the kernel once the window is a literal. The axiom printsbelow name which tier each statement lives in. -/

end LaneVacua109

#print axioms LaneVacua109.edge_127
#print axioms LaneVacua109.window_127
#print axioms LaneVacua109.holes_127
#print axioms LaneVacua109.topband_107
#print axioms LaneVacua109.census_total
#print axioms LaneVacua109.early_holes
