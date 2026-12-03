-- # c21-110: THE COVERAGE VERDICT OVER THE WHOLE FAMILY
--
-- Leaf: Erdos470.erdos_470.variants.odd_weird_10_pow_21.R1.H1.R1.H1.R1.H2.R1.H2 (lefttosolve.com).
--
-- c21-110 sorted the family into ONE theorem: every census prime of every branch has its quotient v = (6p - 624) q / p
-- in S, on one of the nine holes of S, or above 624. A filing is made at one branch, so this round hands that statement
-- to each of the nineteen branches (verdict_p) with the three counts of that branch census (in S, on a hole, past 624).
-- The table, as card = in S + on a hole + past 624: 107: 494 = 484 + 6 + 4; 109: 311 = 305 + 3 + 3; 113: 184 = 180 + 4;
-- 127: 75 = 73 + 1 + 1; 131: 64 = 61 + 3; 137: 51 = 49 + 1 + 1; 139: 46 = 46; 149: 33 = 32 + 1; 151: 31 = 30 + 1;
-- 157: 26; 163: 23; 167: 20 = 19 + 0 + 1; 173: 15; 179: 12; 181: 11; 191: 7 = 6 + 0 + 1; 193: 4; 197: 2; 199: 1.
-- The columns sum to the family count, 1410 = 1379 + 20 + 11. Two family facts fall out of the table: the holes of S are
-- an early-branch problem (holes_are_early: from p = 157 no census quotient is on a hole at all), and only six branches
-- put a quotient past 624 (past624_from: 107, 109, 127, 137, 167, 191). The verdicts cost no computation -- each is
-- census_verdict read at its branch, with a native_decide only for the fact that the branch is a branch.
-- Each branch also names its own arithmetic: floorb_p / floorhit_p give the floor of v at that branch, ceilingv_p the top,
-- holevals_p the holes it meets, pastvals_p the quotients past 624. The floors rise with p: 18, 31, 60, 142, 169, 200,
-- 225, 273, 293, 330, 362, 391, 428, 455, 487, 527, 545, 563, 604. The holes are met at eight branches (107 meets
-- 310, 313, 314, 317 and 622; 109 meets 307, 310 and 317; 113 meets 307, 312, 314 and 622; 127 meets 307; 131 meets 310,
-- 317 and 622; 137 meets 622; 149 meets 313; 151 meets 311) and nothing at or above 157 meets one.
-- Lane assets: sweep77.lean (EOf, SD, sigma1_eq, sigma1_SD, SD_315, SD_mul_prime, SD_315p, E_six), vacua104.lean (S,
-- S_ex, the covers, the named members) and the family block of vacua105.lean, restated so this file is self-contained.
-- Tree credit: @AndrewRegnier, reduction artnoage (PR 97438).
import Mathlib

set_option maxHeartbeats 4000000
set_option maxRecDepth 20000

namespace LaneVacua111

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


/-! ## THE GAP, THE BRIDGE, AND THE SIDE OF S -/

/-! c21-108 found the holes of S inside the census; this round puts the whole family in order. Every census prime of
every branch has its quotient v = (6p - 624) q / p in exactly one of four places: at most 306, where S_cover_low puts
it in S; in the gap 307 to 317, where it is in S exactly when it is 308, 309, 315 or 316; in 318 to 621, where
S_cover_high puts it in S; or above 621, and above 624 nothing is in S at all because S is the subset sums of the
twelve divisors of 315 and they add to 624. -/

def holes : Finset ℕ := {2, 307, 310, 311, 312, 313, 314, 317, 622}
def bridge : Finset ℕ := {308, 309, 315, 316}

/-- All nine holes of S in [0 , 624], as c21-104's S_ex lists them. -/
theorem holes_not_in_S : ∀ h ∈ holes, ¬ (h ∈ S) := by native_decide

/-- Two kernel facts about the shape of the hole set: the holes other than 2 and 622 are exactly the seven values in
the gap, and the four bridge values sit inside that gap. No membership of S is asked here, which is why the kernel can
answer them; the membership questions all go to the VM (c21-108 measured why). -/
theorem holes_are_the_gap : holes \ {2, 622} = {307, 310, 311, 312, 313, 314, 317} := by decide
theorem bridge_in_the_gap : bridge ⊆ Finset.Icc 307 317 := by decide

/-- **THE WIDEST WINDOW IN THE FAMILY**, stated for the record: p = 107 scans the 3636 integers from 109 to 3744. -/
theorem span_107 : (Finset.Icc 109 3744).card = 3636 := by decide

/-! ## THE FOUR PLACES A CENSUS QUOTIENT CAN LAND -/

theorem floor_ge : ∀ p ∈ branches, ∀ q ∈ window p, 3 ≤ (coef p * q) / p := by native_decide

/-- **BAND A OVER THE WHOLE FAMILY**: a census quotient at most 306 is in S. This is c21-105's census_in_S with the
p >= 157 scope removed -- the scope was never about the band, it was about the holes (c21-108). -/
theorem bandA_family : ∀ p ∈ branches, ∀ q ∈ window p, ((coef p * q) / p ≤ 306) → ((coef p * q) / p) ∈ S := by
  intro p hp q hq hv
  exact S_cover_low (Finset.mem_Icc.mpr ⟨ floor_ge p hp q hq, hv ⟩)

/-- **BAND B OVER THE WHOLE FAMILY**, by S_cover_high. -/
theorem bandB_family : ∀ p ∈ branches, ∀ q ∈ window p, (318 ≤ (coef p * q) / p ∧ (coef p * q) / p ≤ 621) → ((coef p * q) / p) ∈ S := by
  intro p hp q hq hv
  exact S_cover_high (Finset.mem_Icc.mpr hv)

/-- **THE GAP, ELEVEN VALUES AT A TIME**: in 307 to 317 a number is in S exactly when it is one of the four bridges,
so a census prime there is covered or on a hole, with nothing in between. -/
theorem gap_verdict : ∀ v ∈ Finset.Icc 307 317, v ∈ S ∨ v ∈ holes := by native_decide

/-- **S CANNOT REACH PAST 624**: it is the subset sums of the divisors of 315, and they add to 624. -/
theorem S_le_624 : S ⊆ Finset.Icc 0 624 := by native_decide
theorem over_end : ∀ n, 624 < n → ¬ (n ∈ S) := by
  intro n hn hnS
  have hb := S_le_624 hnS
  rw [Finset.mem_Icc] at hb
  omega

/- **THE COVERAGE VERDICT OVER THE FAMILY.** For every branch p and every census prime q of that branch, the
quotient (6p - 624) q / p lies in S, or on one of the nine holes, or above 624. Nothing is unaccounted for, and the
proof is coverage: the two band lemmas, an eleven-value check on the gap, and a nineteen-value check on the top band. -/
/-- **THE FOUR PLACES, STATED FOR THE FAMILY.** The split is arithmetic, so this is a closed statement (the kernel and the VM both refuse to decide a goal that still mentions p and q), and census_verdict is what follows from it. -/
theorem split_family : ∀ p ∈ branches, ∀ q ∈ window p,
    ((coef p * q) / p) ≤ 306 ∨ (307 ≤ (coef p * q) / p ∧ (coef p * q) / p ≤ 317)
    ∨ (318 ≤ (coef p * q) / p ∧ (coef p * q) / p ≤ 621) ∨ 621 < ((coef p * q) / p) := by native_decide

/-- **THE TOP BAND IS WHERE THE REACH OF S IS TESTED.** Above 621 the family puts nineteen quotients: four at 622, which is a hole, two at 623 and two at 624, which S reaches, and eleven past 624. Stated closed over the family, the VM decides it, and that is the last case of the verdict. -/
theorem top_band : ∀ p ∈ branches, ∀ q ∈ window p, (621 < ((coef p * q) / p)) →
    ((coef p * q) / p) ∈ S ∨ ((coef p * q) / p) ∈ holes ∨ 624 < ((coef p * q) / p) := by native_decide
theorem census_verdict : ∀ p ∈ branches, ∀ q ∈ window p,
    ((coef p * q) / p) ∈ S ∨ ((coef p * q) / p) ∈ holes ∨ 624 < ((coef p * q) / p) := by
  intro p hp q hq
  have hsplit := split_family p hp q hq
  rcases hsplit with h | h | h | h
  case inl =>
    left
    exact bandA_family p hp q hq h
  case inr.inl =>
    have hg : ((coef p * q) / p) ∈ Finset.Icc 307 317 := Finset.mem_Icc.mpr h
    rcases gap_verdict _ hg with hs | hh
    case inl =>
      left
      exact hs
    case inr =>
      right
      left
      exact hh
  case inr.inr.inl =>
    left
    exact bandB_family p hp q hq h
  case inr.inr.inr =>
    exact top_band p hp q hq h

/-! ## THE CENSUS COUNTED -/

/-- **1410 census primes over the nineteen branches, counted per branch** (the windows overlap: 211 is in the windows
of 197 and 199 both). -/
theorem census_total : Finset.sum branches (fun p => (window p).card) = 1410 := by native_decide

/-- **1379 of them have their quotient in S** -- 578 by band A, 789 by band B, 8 by a bridge value, and 4 above 621
that S reaches (623 and 624 are subset sums, 622 is not). -/
theorem census_in_S_count : Finset.sum branches (fun p => ((window p).filter (fun q => (coef p * q) / p ∈ S)).card) = 1379 := by
  native_decide

/-- **20 land on a hole** (16 in the gap 307 to 317 and 4 on the hole 622), **24 land in the gap** (the 16 plus the 8
bridges), and **11 land above 624**, where S cannot reach: the quotients there are 625, 626, 627, 628 and 629. -/
theorem census_holes : Finset.sum branches (fun p => ((window p).filter (fun q => (coef p * q) / p ∈ holes)).card) = 20 := by
  native_decide
theorem census_gap : Finset.sum branches (fun p => ((window p).filter (fun q => 307 ≤ (coef p * q) / p ∧ (coef p * q) / p ≤ 317)).card) = 24 := by
  native_decide
theorem census_over : Finset.sum branches (fun p => ((window p).filter (fun q => 624 < (coef p * q) / p)).card) = 11 := by
  native_decide

/-- The hole 2 is never a census quotient: the family floor is 18 (at p = 107), and from p = 157 the floor is 330. -/
theorem no_two : ∀ p ∈ branches, ∀ q ∈ window p, ((coef p * q) / p) ≠ 2 := by native_decide

/-! ## THE VERDICT AND THE TABLE, BRANCH BY BRANCH -/

/-! c21-110 proved the verdict once for the family. A filing is made at one branch, so this round gives each of the nineteen branches its own verdict and its own three counts. The verdicts are the family theorem read at a branch, so they cost no computation; the counts are the 19-way split of 1410 = 1379 in S + 20 on a hole + 11 past 624. -/
/-- **p = 107.** Census 494 primes: 484 with their quotient in S, 6 on a hole of S, 4 past 624. The quotient of this branch runs from 18 to 628, and the holes it meets are [310, 313, 314, 317, 622]. -/
theorem wincard_107 : (window 107).card = 494 := by native_decide
theorem inS_107 : ((window 107).filter (fun q => (coef 107 * q) / 107 ∈ S)).card = 484 := by native_decide
theorem onhole_107 : ((window 107).filter (fun q => (coef 107 * q) / 107 ∈ holes)).card = 6 := by native_decide
theorem past624_107 : ((window 107).filter (fun q => 624 < (coef 107 * q) / 107)).card = 4 := by native_decide
theorem verdict_107 : ∀ q ∈ window 107,
    ((coef 107 * q) / 107) ∈ S ∨ ((coef 107 * q) / 107) ∈ holes ∨ 624 < ((coef 107 * q) / 107) := by
  intro q hq
  have hp : (107 : ℕ) ∈ branches := by native_decide
  exact census_verdict 107 hp q hq
theorem floorb_107 : ∀ q ∈ window 107, 17 < ((coef 107 * q) / 107) := by native_decide
theorem floorhit_107 : 18 ∈ (window 107).image (fun q => (coef 107 * q) / 107) := by native_decide
theorem ceilingv_107 : ∀ q ∈ window 107, ((coef 107 * q) / 107) ≤ 628 := by native_decide
theorem holevals_107 : ((window 107).image (fun q => (coef 107 * q) / 107)).filter (fun v => v ∈ holes) = {310, 313, 314, 317, 622} := by native_decide

/-- **p = 109.** Census 311 primes: 305 with their quotient in S, 3 on a hole of S, 3 past 624. The quotient of this branch runs from 31 to 629, and the holes it meets are [307, 310, 317]. -/
theorem wincard_109 : (window 109).card = 311 := by native_decide
theorem inS_109 : ((window 109).filter (fun q => (coef 109 * q) / 109 ∈ S)).card = 305 := by native_decide
theorem onhole_109 : ((window 109).filter (fun q => (coef 109 * q) / 109 ∈ holes)).card = 3 := by native_decide
theorem past624_109 : ((window 109).filter (fun q => 624 < (coef 109 * q) / 109)).card = 3 := by native_decide
theorem verdict_109 : ∀ q ∈ window 109,
    ((coef 109 * q) / 109) ∈ S ∨ ((coef 109 * q) / 109) ∈ holes ∨ 624 < ((coef 109 * q) / 109) := by
  intro q hq
  have hp : (109 : ℕ) ∈ branches := by native_decide
  exact census_verdict 109 hp q hq
theorem floorb_109 : ∀ q ∈ window 109, 30 < ((coef 109 * q) / 109) := by native_decide
theorem floorhit_109 : 31 ∈ (window 109).image (fun q => (coef 109 * q) / 109) := by native_decide
theorem ceilingv_109 : ∀ q ∈ window 109, ((coef 109 * q) / 109) ≤ 629 := by native_decide
theorem holevals_109 : ((window 109).image (fun q => (coef 109 * q) / 109)).filter (fun v => v ∈ holes) = {307, 310, 317} := by native_decide

/-- **p = 113.** Census 184 primes: 180 with their quotient in S, 4 on a hole of S, 0 past 624. The quotient of this branch runs from 60 to 624, and the holes it meets are [307, 312, 314, 622]. -/
theorem wincard_113 : (window 113).card = 184 := by native_decide
theorem inS_113 : ((window 113).filter (fun q => (coef 113 * q) / 113 ∈ S)).card = 180 := by native_decide
theorem onhole_113 : ((window 113).filter (fun q => (coef 113 * q) / 113 ∈ holes)).card = 4 := by native_decide
theorem past624_113 : ((window 113).filter (fun q => 624 < (coef 113 * q) / 113)).card = 0 := by native_decide
theorem verdict_113 : ∀ q ∈ window 113,
    ((coef 113 * q) / 113) ∈ S ∨ ((coef 113 * q) / 113) ∈ holes ∨ 624 < ((coef 113 * q) / 113) := by
  intro q hq
  have hp : (113 : ℕ) ∈ branches := by native_decide
  exact census_verdict 113 hp q hq
theorem floorb_113 : ∀ q ∈ window 113, 59 < ((coef 113 * q) / 113) := by native_decide
theorem floorhit_113 : 60 ∈ (window 113).image (fun q => (coef 113 * q) / 113) := by native_decide
theorem ceilingv_113 : ∀ q ∈ window 113, ((coef 113 * q) / 113) ≤ 624 := by native_decide
theorem holevals_113 : ((window 113).image (fun q => (coef 113 * q) / 113)).filter (fun v => v ∈ holes) = {307, 312, 314, 622} := by native_decide

/-- **p = 127.** Census 75 primes: 73 with their quotient in S, 1 on a hole of S, 1 past 624. The quotient of this branch runs from 142 to 626, and the holes it meets are [307]. -/
theorem wincard_127 : (window 127).card = 75 := by native_decide
theorem inS_127 : ((window 127).filter (fun q => (coef 127 * q) / 127 ∈ S)).card = 73 := by native_decide
theorem onhole_127 : ((window 127).filter (fun q => (coef 127 * q) / 127 ∈ holes)).card = 1 := by native_decide
theorem past624_127 : ((window 127).filter (fun q => 624 < (coef 127 * q) / 127)).card = 1 := by native_decide
theorem verdict_127 : ∀ q ∈ window 127,
    ((coef 127 * q) / 127) ∈ S ∨ ((coef 127 * q) / 127) ∈ holes ∨ 624 < ((coef 127 * q) / 127) := by
  intro q hq
  have hp : (127 : ℕ) ∈ branches := by native_decide
  exact census_verdict 127 hp q hq
theorem floorb_127 : ∀ q ∈ window 127, 141 < ((coef 127 * q) / 127) := by native_decide
theorem floorhit_127 : 142 ∈ (window 127).image (fun q => (coef 127 * q) / 127) := by native_decide
theorem ceilingv_127 : ∀ q ∈ window 127, ((coef 127 * q) / 127) ≤ 626 := by native_decide
theorem holevals_127 : ((window 127).image (fun q => (coef 127 * q) / 127)).filter (fun v => v ∈ holes) = {307} := by native_decide

/-- **p = 131.** Census 64 primes: 61 with their quotient in S, 3 on a hole of S, 0 past 624. The quotient of this branch runs from 169 to 622, and the holes it meets are [310, 317, 622]. -/
theorem wincard_131 : (window 131).card = 64 := by native_decide
theorem inS_131 : ((window 131).filter (fun q => (coef 131 * q) / 131 ∈ S)).card = 61 := by native_decide
theorem onhole_131 : ((window 131).filter (fun q => (coef 131 * q) / 131 ∈ holes)).card = 3 := by native_decide
theorem past624_131 : ((window 131).filter (fun q => 624 < (coef 131 * q) / 131)).card = 0 := by native_decide
theorem verdict_131 : ∀ q ∈ window 131,
    ((coef 131 * q) / 131) ∈ S ∨ ((coef 131 * q) / 131) ∈ holes ∨ 624 < ((coef 131 * q) / 131) := by
  intro q hq
  have hp : (131 : ℕ) ∈ branches := by native_decide
  exact census_verdict 131 hp q hq
theorem floorb_131 : ∀ q ∈ window 131, 168 < ((coef 131 * q) / 131) := by native_decide
theorem floorhit_131 : 169 ∈ (window 131).image (fun q => (coef 131 * q) / 131) := by native_decide
theorem ceilingv_131 : ∀ q ∈ window 131, ((coef 131 * q) / 131) ≤ 622 := by native_decide
theorem holevals_131 : ((window 131).image (fun q => (coef 131 * q) / 131)).filter (fun v => v ∈ holes) = {310, 317, 622} := by native_decide

/-- **p = 137.** Census 51 primes: 49 with their quotient in S, 1 on a hole of S, 1 past 624. The quotient of this branch runs from 200 to 625, and the holes it meets are [622]. -/
theorem wincard_137 : (window 137).card = 51 := by native_decide
theorem inS_137 : ((window 137).filter (fun q => (coef 137 * q) / 137 ∈ S)).card = 49 := by native_decide
theorem onhole_137 : ((window 137).filter (fun q => (coef 137 * q) / 137 ∈ holes)).card = 1 := by native_decide
theorem past624_137 : ((window 137).filter (fun q => 624 < (coef 137 * q) / 137)).card = 1 := by native_decide
theorem verdict_137 : ∀ q ∈ window 137,
    ((coef 137 * q) / 137) ∈ S ∨ ((coef 137 * q) / 137) ∈ holes ∨ 624 < ((coef 137 * q) / 137) := by
  intro q hq
  have hp : (137 : ℕ) ∈ branches := by native_decide
  exact census_verdict 137 hp q hq
theorem floorb_137 : ∀ q ∈ window 137, 199 < ((coef 137 * q) / 137) := by native_decide
theorem floorhit_137 : 200 ∈ (window 137).image (fun q => (coef 137 * q) / 137) := by native_decide
theorem ceilingv_137 : ∀ q ∈ window 137, ((coef 137 * q) / 137) ≤ 625 := by native_decide
theorem holevals_137 : ((window 137).image (fun q => (coef 137 * q) / 137)).filter (fun v => v ∈ holes) = {622} := by native_decide

/-- **p = 139.** Census 46 primes: 46 with their quotient in S, 0 on a hole of S, 0 past 624. The quotient of this branch runs from 225 to 617, and the holes it meets are []. -/
theorem wincard_139 : (window 139).card = 46 := by native_decide
theorem inS_139 : ((window 139).filter (fun q => (coef 139 * q) / 139 ∈ S)).card = 46 := by native_decide
theorem onhole_139 : ((window 139).filter (fun q => (coef 139 * q) / 139 ∈ holes)).card = 0 := by native_decide
theorem past624_139 : ((window 139).filter (fun q => 624 < (coef 139 * q) / 139)).card = 0 := by native_decide
theorem verdict_139 : ∀ q ∈ window 139,
    ((coef 139 * q) / 139) ∈ S ∨ ((coef 139 * q) / 139) ∈ holes ∨ 624 < ((coef 139 * q) / 139) := by
  intro q hq
  have hp : (139 : ℕ) ∈ branches := by native_decide
  exact census_verdict 139 hp q hq
theorem floorb_139 : ∀ q ∈ window 139, 224 < ((coef 139 * q) / 139) := by native_decide
theorem floorhit_139 : 225 ∈ (window 139).image (fun q => (coef 139 * q) / 139) := by native_decide
theorem ceilingv_139 : ∀ q ∈ window 139, ((coef 139 * q) / 139) ≤ 617 := by native_decide
theorem holevals_139 : ((window 139).image (fun q => (coef 139 * q) / 139)).filter (fun v => v ∈ holes) = ∅ := by native_decide

/-- **p = 149.** Census 33 primes: 32 with their quotient in S, 1 on a hole of S, 0 past 624. The quotient of this branch runs from 273 to 610, and the holes it meets are [313]. -/
theorem wincard_149 : (window 149).card = 33 := by native_decide
theorem inS_149 : ((window 149).filter (fun q => (coef 149 * q) / 149 ∈ S)).card = 32 := by native_decide
theorem onhole_149 : ((window 149).filter (fun q => (coef 149 * q) / 149 ∈ holes)).card = 1 := by native_decide
theorem past624_149 : ((window 149).filter (fun q => 624 < (coef 149 * q) / 149)).card = 0 := by native_decide
theorem verdict_149 : ∀ q ∈ window 149,
    ((coef 149 * q) / 149) ∈ S ∨ ((coef 149 * q) / 149) ∈ holes ∨ 624 < ((coef 149 * q) / 149) := by
  intro q hq
  have hp : (149 : ℕ) ∈ branches := by native_decide
  exact census_verdict 149 hp q hq
theorem floorb_149 : ∀ q ∈ window 149, 272 < ((coef 149 * q) / 149) := by native_decide
theorem floorhit_149 : 273 ∈ (window 149).image (fun q => (coef 149 * q) / 149) := by native_decide
theorem ceilingv_149 : ∀ q ∈ window 149, ((coef 149 * q) / 149) ≤ 610 := by native_decide
theorem holevals_149 : ((window 149).image (fun q => (coef 149 * q) / 149)).filter (fun v => v ∈ holes) = {313} := by native_decide

/-- **p = 151.** Census 31 primes: 30 with their quotient in S, 1 on a hole of S, 0 past 624. The quotient of this branch runs from 293 to 618, and the holes it meets are [311]. -/
theorem wincard_151 : (window 151).card = 31 := by native_decide
theorem inS_151 : ((window 151).filter (fun q => (coef 151 * q) / 151 ∈ S)).card = 30 := by native_decide
theorem onhole_151 : ((window 151).filter (fun q => (coef 151 * q) / 151 ∈ holes)).card = 1 := by native_decide
theorem past624_151 : ((window 151).filter (fun q => 624 < (coef 151 * q) / 151)).card = 0 := by native_decide
theorem verdict_151 : ∀ q ∈ window 151,
    ((coef 151 * q) / 151) ∈ S ∨ ((coef 151 * q) / 151) ∈ holes ∨ 624 < ((coef 151 * q) / 151) := by
  intro q hq
  have hp : (151 : ℕ) ∈ branches := by native_decide
  exact census_verdict 151 hp q hq
theorem floorb_151 : ∀ q ∈ window 151, 292 < ((coef 151 * q) / 151) := by native_decide
theorem floorhit_151 : 293 ∈ (window 151).image (fun q => (coef 151 * q) / 151) := by native_decide
theorem ceilingv_151 : ∀ q ∈ window 151, ((coef 151 * q) / 151) ≤ 618 := by native_decide
theorem holevals_151 : ((window 151).image (fun q => (coef 151 * q) / 151)).filter (fun v => v ∈ holes) = {311} := by native_decide

/-- **p = 157.** Census 26 primes: 26 with their quotient in S, 0 on a hole of S, 0 past 624. The quotient of this branch runs from 330 to 621, and the holes it meets are []. -/
theorem wincard_157 : (window 157).card = 26 := by native_decide
theorem inS_157 : ((window 157).filter (fun q => (coef 157 * q) / 157 ∈ S)).card = 26 := by native_decide
theorem onhole_157 : ((window 157).filter (fun q => (coef 157 * q) / 157 ∈ holes)).card = 0 := by native_decide
theorem past624_157 : ((window 157).filter (fun q => 624 < (coef 157 * q) / 157)).card = 0 := by native_decide
theorem verdict_157 : ∀ q ∈ window 157,
    ((coef 157 * q) / 157) ∈ S ∨ ((coef 157 * q) / 157) ∈ holes ∨ 624 < ((coef 157 * q) / 157) := by
  intro q hq
  have hp : (157 : ℕ) ∈ branches := by native_decide
  exact census_verdict 157 hp q hq
theorem floorb_157 : ∀ q ∈ window 157, 329 < ((coef 157 * q) / 157) := by native_decide
theorem floorhit_157 : 330 ∈ (window 157).image (fun q => (coef 157 * q) / 157) := by native_decide
theorem ceilingv_157 : ∀ q ∈ window 157, ((coef 157 * q) / 157) ≤ 621 := by native_decide
theorem holevals_157 : ((window 157).image (fun q => (coef 157 * q) / 157)).filter (fun v => v ∈ holes) = ∅ := by native_decide

/-- **p = 163.** Census 23 primes: 23 with their quotient in S, 0 on a hole of S, 0 past 624. The quotient of this branch runs from 362 to 614, and the holes it meets are []. -/
theorem wincard_163 : (window 163).card = 23 := by native_decide
theorem inS_163 : ((window 163).filter (fun q => (coef 163 * q) / 163 ∈ S)).card = 23 := by native_decide
theorem onhole_163 : ((window 163).filter (fun q => (coef 163 * q) / 163 ∈ holes)).card = 0 := by native_decide
theorem past624_163 : ((window 163).filter (fun q => 624 < (coef 163 * q) / 163)).card = 0 := by native_decide
theorem verdict_163 : ∀ q ∈ window 163,
    ((coef 163 * q) / 163) ∈ S ∨ ((coef 163 * q) / 163) ∈ holes ∨ 624 < ((coef 163 * q) / 163) := by
  intro q hq
  have hp : (163 : ℕ) ∈ branches := by native_decide
  exact census_verdict 163 hp q hq
theorem floorb_163 : ∀ q ∈ window 163, 361 < ((coef 163 * q) / 163) := by native_decide
theorem floorhit_163 : 362 ∈ (window 163).image (fun q => (coef 163 * q) / 163) := by native_decide
theorem ceilingv_163 : ∀ q ∈ window 163, ((coef 163 * q) / 163) ≤ 614 := by native_decide
theorem holevals_163 : ((window 163).image (fun q => (coef 163 * q) / 163)).filter (fun v => v ∈ holes) = ∅ := by native_decide

/-- **p = 167.** Census 20 primes: 19 with their quotient in S, 0 on a hole of S, 1 past 624. The quotient of this branch runs from 391 to 626, and the holes it meets are []. -/
theorem wincard_167 : (window 167).card = 20 := by native_decide
theorem inS_167 : ((window 167).filter (fun q => (coef 167 * q) / 167 ∈ S)).card = 19 := by native_decide
theorem onhole_167 : ((window 167).filter (fun q => (coef 167 * q) / 167 ∈ holes)).card = 0 := by native_decide
theorem past624_167 : ((window 167).filter (fun q => 624 < (coef 167 * q) / 167)).card = 1 := by native_decide
theorem verdict_167 : ∀ q ∈ window 167,
    ((coef 167 * q) / 167) ∈ S ∨ ((coef 167 * q) / 167) ∈ holes ∨ 624 < ((coef 167 * q) / 167) := by
  intro q hq
  have hp : (167 : ℕ) ∈ branches := by native_decide
  exact census_verdict 167 hp q hq
theorem floorb_167 : ∀ q ∈ window 167, 390 < ((coef 167 * q) / 167) := by native_decide
theorem floorhit_167 : 391 ∈ (window 167).image (fun q => (coef 167 * q) / 167) := by native_decide
theorem ceilingv_167 : ∀ q ∈ window 167, ((coef 167 * q) / 167) ≤ 626 := by native_decide
theorem holevals_167 : ((window 167).image (fun q => (coef 167 * q) / 167)).filter (fun v => v ∈ holes) = ∅ := by native_decide

/-- **p = 173.** Census 15 primes: 15 with their quotient in S, 0 on a hole of S, 0 past 624. The quotient of this branch runs from 428 to 615, and the holes it meets are []. -/
theorem wincard_173 : (window 173).card = 15 := by native_decide
theorem inS_173 : ((window 173).filter (fun q => (coef 173 * q) / 173 ∈ S)).card = 15 := by native_decide
theorem onhole_173 : ((window 173).filter (fun q => (coef 173 * q) / 173 ∈ holes)).card = 0 := by native_decide
theorem past624_173 : ((window 173).filter (fun q => 624 < (coef 173 * q) / 173)).card = 0 := by native_decide
theorem verdict_173 : ∀ q ∈ window 173,
    ((coef 173 * q) / 173) ∈ S ∨ ((coef 173 * q) / 173) ∈ holes ∨ 624 < ((coef 173 * q) / 173) := by
  intro q hq
  have hp : (173 : ℕ) ∈ branches := by native_decide
  exact census_verdict 173 hp q hq
theorem floorb_173 : ∀ q ∈ window 173, 427 < ((coef 173 * q) / 173) := by native_decide
theorem floorhit_173 : 428 ∈ (window 173).image (fun q => (coef 173 * q) / 173) := by native_decide
theorem ceilingv_173 : ∀ q ∈ window 173, ((coef 173 * q) / 173) ≤ 615 := by native_decide
theorem holevals_173 : ((window 173).image (fun q => (coef 173 * q) / 173)).filter (fun v => v ∈ holes) = ∅ := by native_decide

/-- **p = 179.** Census 12 primes: 12 with their quotient in S, 0 on a hole of S, 0 past 624. The quotient of this branch runs from 455 to 605, and the holes it meets are []. -/
theorem wincard_179 : (window 179).card = 12 := by native_decide
theorem inS_179 : ((window 179).filter (fun q => (coef 179 * q) / 179 ∈ S)).card = 12 := by native_decide
theorem onhole_179 : ((window 179).filter (fun q => (coef 179 * q) / 179 ∈ holes)).card = 0 := by native_decide
theorem past624_179 : ((window 179).filter (fun q => 624 < (coef 179 * q) / 179)).card = 0 := by native_decide
theorem verdict_179 : ∀ q ∈ window 179,
    ((coef 179 * q) / 179) ∈ S ∨ ((coef 179 * q) / 179) ∈ holes ∨ 624 < ((coef 179 * q) / 179) := by
  intro q hq
  have hp : (179 : ℕ) ∈ branches := by native_decide
  exact census_verdict 179 hp q hq
theorem floorb_179 : ∀ q ∈ window 179, 454 < ((coef 179 * q) / 179) := by native_decide
theorem floorhit_179 : 455 ∈ (window 179).image (fun q => (coef 179 * q) / 179) := by native_decide
theorem ceilingv_179 : ∀ q ∈ window 179, ((coef 179 * q) / 179) ≤ 605 := by native_decide
theorem holevals_179 : ((window 179).image (fun q => (coef 179 * q) / 179)).filter (fun v => v ∈ holes) = ∅ := by native_decide

/-- **p = 181.** Census 11 primes: 11 with their quotient in S, 0 on a hole of S, 0 past 624. The quotient of this branch runs from 487 to 615, and the holes it meets are []. -/
theorem wincard_181 : (window 181).card = 11 := by native_decide
theorem inS_181 : ((window 181).filter (fun q => (coef 181 * q) / 181 ∈ S)).card = 11 := by native_decide
theorem onhole_181 : ((window 181).filter (fun q => (coef 181 * q) / 181 ∈ holes)).card = 0 := by native_decide
theorem past624_181 : ((window 181).filter (fun q => 624 < (coef 181 * q) / 181)).card = 0 := by native_decide
theorem verdict_181 : ∀ q ∈ window 181,
    ((coef 181 * q) / 181) ∈ S ∨ ((coef 181 * q) / 181) ∈ holes ∨ 624 < ((coef 181 * q) / 181) := by
  intro q hq
  have hp : (181 : ℕ) ∈ branches := by native_decide
  exact census_verdict 181 hp q hq
theorem floorb_181 : ∀ q ∈ window 181, 486 < ((coef 181 * q) / 181) := by native_decide
theorem floorhit_181 : 487 ∈ (window 181).image (fun q => (coef 181 * q) / 181) := by native_decide
theorem ceilingv_181 : ∀ q ∈ window 181, ((coef 181 * q) / 181) ≤ 615 := by native_decide
theorem holevals_181 : ((window 181).image (fun q => (coef 181 * q) / 181)).filter (fun v => v ∈ holes) = ∅ := by native_decide

/-- **p = 191.** Census 7 primes: 6 with their quotient in S, 0 on a hole of S, 1 past 624. The quotient of this branch runs from 527 to 625, and the holes it meets are []. -/
theorem wincard_191 : (window 191).card = 7 := by native_decide
theorem inS_191 : ((window 191).filter (fun q => (coef 191 * q) / 191 ∈ S)).card = 6 := by native_decide
theorem onhole_191 : ((window 191).filter (fun q => (coef 191 * q) / 191 ∈ holes)).card = 0 := by native_decide
theorem past624_191 : ((window 191).filter (fun q => 624 < (coef 191 * q) / 191)).card = 1 := by native_decide
theorem verdict_191 : ∀ q ∈ window 191,
    ((coef 191 * q) / 191) ∈ S ∨ ((coef 191 * q) / 191) ∈ holes ∨ 624 < ((coef 191 * q) / 191) := by
  intro q hq
  have hp : (191 : ℕ) ∈ branches := by native_decide
  exact census_verdict 191 hp q hq
theorem floorb_191 : ∀ q ∈ window 191, 526 < ((coef 191 * q) / 191) := by native_decide
theorem floorhit_191 : 527 ∈ (window 191).image (fun q => (coef 191 * q) / 191) := by native_decide
theorem ceilingv_191 : ∀ q ∈ window 191, ((coef 191 * q) / 191) ≤ 625 := by native_decide
theorem holevals_191 : ((window 191).image (fun q => (coef 191 * q) / 191)).filter (fun v => v ∈ holes) = ∅ := by native_decide

/-- **p = 193.** Census 4 primes: 4 with their quotient in S, 0 on a hole of S, 0 past 624. The quotient of this branch runs from 545 to 617, and the holes it meets are []. -/
theorem wincard_193 : (window 193).card = 4 := by native_decide
theorem inS_193 : ((window 193).filter (fun q => (coef 193 * q) / 193 ∈ S)).card = 4 := by native_decide
theorem onhole_193 : ((window 193).filter (fun q => (coef 193 * q) / 193 ∈ holes)).card = 0 := by native_decide
theorem past624_193 : ((window 193).filter (fun q => 624 < (coef 193 * q) / 193)).card = 0 := by native_decide
theorem verdict_193 : ∀ q ∈ window 193,
    ((coef 193 * q) / 193) ∈ S ∨ ((coef 193 * q) / 193) ∈ holes ∨ 624 < ((coef 193 * q) / 193) := by
  intro q hq
  have hp : (193 : ℕ) ∈ branches := by native_decide
  exact census_verdict 193 hp q hq
theorem floorb_193 : ∀ q ∈ window 193, 544 < ((coef 193 * q) / 193) := by native_decide
theorem floorhit_193 : 545 ∈ (window 193).image (fun q => (coef 193 * q) / 193) := by native_decide
theorem ceilingv_193 : ∀ q ∈ window 193, ((coef 193 * q) / 193) ≤ 617 := by native_decide
theorem holevals_193 : ((window 193).image (fun q => (coef 193 * q) / 193)).filter (fun v => v ∈ holes) = ∅ := by native_decide

/-- **p = 197.** Census 2 primes: 2 with their quotient in S, 0 on a hole of S, 0 past 624. The quotient of this branch runs from 563 to 597, and the holes it meets are []. -/
theorem wincard_197 : (window 197).card = 2 := by native_decide
theorem inS_197 : ((window 197).filter (fun q => (coef 197 * q) / 197 ∈ S)).card = 2 := by native_decide
theorem onhole_197 : ((window 197).filter (fun q => (coef 197 * q) / 197 ∈ holes)).card = 0 := by native_decide
theorem past624_197 : ((window 197).filter (fun q => 624 < (coef 197 * q) / 197)).card = 0 := by native_decide
theorem verdict_197 : ∀ q ∈ window 197,
    ((coef 197 * q) / 197) ∈ S ∨ ((coef 197 * q) / 197) ∈ holes ∨ 624 < ((coef 197 * q) / 197) := by
  intro q hq
  have hp : (197 : ℕ) ∈ branches := by native_decide
  exact census_verdict 197 hp q hq
theorem floorb_197 : ∀ q ∈ window 197, 562 < ((coef 197 * q) / 197) := by native_decide
theorem floorhit_197 : 563 ∈ (window 197).image (fun q => (coef 197 * q) / 197) := by native_decide
theorem ceilingv_197 : ∀ q ∈ window 197, ((coef 197 * q) / 197) ≤ 597 := by native_decide
theorem holevals_197 : ((window 197).image (fun q => (coef 197 * q) / 197)).filter (fun v => v ∈ holes) = ∅ := by native_decide

/-- **p = 199.** Census 1 primes: 1 with their quotient in S, 0 on a hole of S, 0 past 624. The quotient of this branch runs from 604 to 604, and the holes it meets are []. -/
theorem wincard_199 : (window 199).card = 1 := by native_decide
theorem inS_199 : ((window 199).filter (fun q => (coef 199 * q) / 199 ∈ S)).card = 1 := by native_decide
theorem onhole_199 : ((window 199).filter (fun q => (coef 199 * q) / 199 ∈ holes)).card = 0 := by native_decide
theorem past624_199 : ((window 199).filter (fun q => 624 < (coef 199 * q) / 199)).card = 0 := by native_decide
theorem verdict_199 : ∀ q ∈ window 199,
    ((coef 199 * q) / 199) ∈ S ∨ ((coef 199 * q) / 199) ∈ holes ∨ 624 < ((coef 199 * q) / 199) := by
  intro q hq
  have hp : (199 : ℕ) ∈ branches := by native_decide
  exact census_verdict 199 hp q hq
theorem floorb_199 : ∀ q ∈ window 199, 603 < ((coef 199 * q) / 199) := by native_decide
theorem floorhit_199 : 604 ∈ (window 199).image (fun q => (coef 199 * q) / 199) := by native_decide
theorem ceilingv_199 : ∀ q ∈ window 199, ((coef 199 * q) / 199) ≤ 604 := by native_decide
theorem holevals_199 : ((window 199).image (fun q => (coef 199 * q) / 199)).filter (fun v => v ∈ holes) = ∅ := by native_decide

theorem pastvals_107 : ((window 107).image (fun q => (coef 107 * q) / 107)).filter (fun v => 624 < v) = {625, 626, 627, 628} := by native_decide

theorem pastvals_109 : ((window 109).image (fun q => (coef 109 * q) / 109)).filter (fun v => 624 < v) = {625, 627, 629} := by native_decide

theorem pastvals_127 : ((window 127).image (fun q => (coef 127 * q) / 127)).filter (fun v => 624 < v) = {626} := by native_decide

theorem pastvals_137 : ((window 137).image (fun q => (coef 137 * q) / 137)).filter (fun v => 624 < v) = {625} := by native_decide

theorem pastvals_167 : ((window 167).image (fun q => (coef 167 * q) / 167)).filter (fun v => 624 < v) = {626} := by native_decide

theorem pastvals_191 : ((window 191).image (fun q => (coef 191 * q) / 191)).filter (fun v => 624 < v) = {625} := by native_decide


/-- **The holes are an early-branch problem.** From p = 157 every census quotient is at least 330, and the only
hole above 330 is 622, which the late windows never reach: no census quotient of a late branch is on a hole at all. -/
theorem holes_are_early : ∀ p ∈ branches, 157 ≤ p → ∀ q ∈ window p, ¬ (((coef p * q) / p) ∈ holes) := by native_decide

/-- **Six branches reach past 624** (107, 109, 127, 137, 167 and 191); the other thirteen keep every census quotient
inside the reach of S. -/
theorem past624_from : ∀ p ∈ branches, ∀ q ∈ window p, 624 < ((coef p * q) / p) → p ∈ ({107, 109, 127, 137, 167, 191} : Finset ℕ) := by native_decide

/-! **WHAT THIS FILE CHANGED IN THE LANE'S READING.** The family verdict is no longer a single quantified statement: each of the nineteen branches carries its own verdict and its own census counts, which is the shape a filing needs. The 19-way table adds up to the family count, and it locates the two hard facts -- the holes of S are met only by the eight branches at or below 151, and only six branches (107, 109, 127, 137, 167, 191) put a census quotient past 624. The axiom prints below name which is which. -/

end LaneVacua111

#print axioms LaneVacua111.verdict_107
#print axioms LaneVacua111.verdict_199
#print axioms LaneVacua111.wincard_107
#print axioms LaneVacua111.inS_107
#print axioms LaneVacua111.onhole_107
#print axioms LaneVacua111.floorb_107
#print axioms LaneVacua111.floorhit_199
#print axioms LaneVacua111.holevals_107
#print axioms LaneVacua111.pastvals_191
#print axioms LaneVacua111.holes_are_early
#print axioms LaneVacua111.past624_from
#print axioms LaneVacua111.census_verdict
#print axioms LaneVacua111.bandA_family
#print axioms LaneVacua111.holes_are_the_gap
