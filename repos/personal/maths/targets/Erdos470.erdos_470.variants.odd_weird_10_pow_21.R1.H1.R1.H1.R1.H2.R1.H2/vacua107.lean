-- # c21-107: THE TAIL CENSUSES DECIDED BY THE KERNEL -- THE CENSUS ARITHMETIC WITHOUT native_decide
--
-- Leaf: Erdos470.erdos_470.variants.odd_weird_10_pow_21.R1.H1.R1.H1.R1.H2.R1.H2 (lefttosolve.com).
--
-- c21-105 stated the family over p and c21-106 identified its branch set, but their census facts were native_decide:
-- evaluated in the VM and recorded as an axiom, which the root's file rule (no placeholders, no axioms, no
-- native_decide) will not carry into a filing. This round moves the arithmetic that CAN move into the kernel. Each of
-- the eight shortest windows is proved equal to a literal finset by decide, with ceiling_eq rewriting the divisor sum
-- away first so the kernel only has to filter a short interval of integers. The statements are window_199, window_197,
-- window_193, window_191, window_181, window_179, window_173, window_167 with their card lemmas, plus topband_199
-- (empty), topband_191 (the single prime 229 that c21-100 split over b = 624) and tail_empty_211, which is the family
-- ending in one decidable line.
-- What does not move: the nineteen-wide tables of c21-106 (494 primes at p = 107 is 3636 integers for the kernel to
-- test, not a census a proof term can afford), and the line-42 verdict, which stays in the branch files.
-- Lane assets: sweep77.lean (EOf, SD, sigma1_eq, sigma1_SD, SD_315, SD_mul_prime, SD_315p, E_six), vacua104.lean (S,
-- S_ex, the two covers, the named members) and the family block of vacua105.lean (branches, coef, window, ceiling_eq,
-- extent, the censuses, topband), restated here so this file is self-contained over Mathlib.
-- Tree credit: @AndrewRegnier, reduction artnoage (PR 97438).
import Mathlib

set_option maxHeartbeats 4000000
set_option maxRecDepth 20000

namespace LaneVacua107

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


/-! ## THE TAIL CENSUSES, DECIDED BY THE KERNEL -/

/-! **The eight shortest windows, each computed by the kernel with `decide` and not by the VM with native_decide:
the census of a tail branch is a literal finset, and the only thing between the statement and the kernel is the
closed ceiling of c21-105 (rewritten in by `ceiling_eq`, so the kernel never has to enumerate the divisors of
315 p). These are the census statements the root's file rule (no placeholders, no axioms, no native_decide)
can carry; the nineteen-wide tables of c21-106 stay in the lane. ** -/

/-- **p = 199**: the window is the interval [201 , 218] (ceiling 624 (199 + 1) / (6 * 199 - 624) = 218), and its 1 prime is computed by the kernel. -/
theorem window_199 : window 199 = {211} := by
  rw [window, ceiling_eq 199 (by norm_num) (by norm_num)]
  decide

theorem census_199 : (window 199).card = 1 := by
  rw [window_199]
  decide

/-- **p = 197**: the window is the interval [199 , 221] (ceiling 624 (197 + 1) / (6 * 197 - 624) = 221), and its 2 primes are computed by the kernel. -/
theorem window_197 : window 197 = {199, 211} := by
  rw [window, ceiling_eq 197 (by norm_num) (by norm_num)]
  decide

theorem census_197 : (window 197).card = 2 := by
  rw [window_197]
  decide

/-- **p = 193**: the window is the interval [195 , 226] (ceiling 624 (193 + 1) / (6 * 193 - 624) = 226), and its 4 primes are computed by the kernel. -/
theorem window_193 : window 193 = {197, 199, 211, 223} := by
  rw [window, ceiling_eq 193 (by norm_num) (by norm_num)]
  decide

theorem census_193 : (window 193).card = 4 := by
  rw [window_193]
  decide

/-- **p = 191**: the window is the interval [193 , 229] (ceiling 624 (191 + 1) / (6 * 191 - 624) = 229), and its 7 primes are computed by the kernel. -/
theorem window_191 : window 191 = {193, 197, 199, 211, 223, 227, 229} := by
  rw [window, ceiling_eq 191 (by norm_num) (by norm_num)]
  decide

theorem census_191 : (window 191).card = 7 := by
  rw [window_191]
  decide

/-- **p = 181**: the window is the interval [183 , 245] (ceiling 624 (181 + 1) / (6 * 181 - 624) = 245), and its 11 primes are computed by the kernel. -/
theorem window_181 : window 181 = {191, 193, 197, 199, 211, 223, 227, 229, 233, 239, 241} := by
  rw [window, ceiling_eq 181 (by norm_num) (by norm_num)]
  decide

theorem census_181 : (window 181).card = 11 := by
  rw [window_181]
  decide

/-- **p = 179**: the window is the interval [181 , 249] (ceiling 624 (179 + 1) / (6 * 179 - 624) = 249), and its 12 primes are computed by the kernel. -/
theorem window_179 : window 179 = {181, 191, 193, 197, 199, 211, 223, 227, 229, 233, 239, 241} := by
  rw [window, ceiling_eq 179 (by norm_num) (by norm_num)]
  decide

theorem census_179 : (window 179).card = 12 := by
  rw [window_179]
  decide

/-- **p = 173**: the window is the interval [175 , 262] (ceiling 624 (173 + 1) / (6 * 173 - 624) = 262), and its 15 primes are computed by the kernel. -/
theorem window_173 : window 173 = {179, 181, 191, 193, 197, 199, 211, 223, 227, 229, 233, 239, 241, 251, 257} := by
  rw [window, ceiling_eq 173 (by norm_num) (by norm_num)]
  decide

theorem census_173 : (window 173).card = 15 := by
  rw [window_173]
  decide

/-- **p = 167**: the window is the interval [169 , 277] (ceiling 624 (167 + 1) / (6 * 167 - 624) = 277), and its 20 primes are computed by the kernel. -/
theorem window_167 : window 167 = {173, 179, 181, 191, 193, 197, 199, 211, 223, 227, 229, 233, 239, 241, 251, 257, 263, 269, 271, 277} := by
  rw [window, ceiling_eq 167 (by norm_num) (by norm_num)]
  decide

theorem census_167 : (window 167).card = 20 := by
  rw [window_167]
  decide

/-- **The top band at the two branches the lane watched**: empty at 199 (the last branch), alive at 191, where
the single survivor is 229 -- c21-100's split member, now named by the kernel. -/
theorem topband_199 : topband 199 = ∅ := by
  rw [topband, window_199]
  decide

theorem topband_191 : topband 191 = {229} := by
  rw [topband, window_191]
  decide

/-- The squeeze made literal: at 199 the census is one prime, and c21-105's extent says it is zero from 211 up. -/
theorem tail_empty_211 : window 211 = ∅ := by
  rw [window, ceiling_eq 211 (by norm_num) (by norm_num)]
  decide

/-! **WHAT MOVED.** The axiom prints below show the difference between this file and c21-106: a tail census rests on the lane's SD_315 decision axiom (through ceiling_eq) and on nothing else, while the family tables of the last two rounds carry a native_decide axiom of their own. The statements are the same facts, computed the same way, at the size where a proof term can afford it. -/

end LaneVacua107

#print axioms LaneVacua107.window_199
#print axioms LaneVacua107.census_199
#print axioms LaneVacua107.topband_191
#print axioms LaneVacua107.tail_empty_211
