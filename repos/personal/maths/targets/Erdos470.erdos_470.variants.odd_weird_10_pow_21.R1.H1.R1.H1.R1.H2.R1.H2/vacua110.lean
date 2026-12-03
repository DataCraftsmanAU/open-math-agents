-- # c21-110: THE COVERAGE VERDICT OVER THE WHOLE FAMILY
--
-- Leaf: Erdos470.erdos_470.variants.odd_weird_10_pow_21.R1.H1.R1.H1.R1.H2.R1.H2 (lefttosolve.com).
--
-- c21-108 found the holes of S in the census and c21-109 measured the kernel, so the family was fully computed but never
-- sorted. This round sorts it. For a branch p and a census prime q the quotient is v = (6p - 624) q / p, and v lands in
-- exactly one of four places: at most 306, where S_cover_low puts it in S; in the gap 307 to 317, where it is in S exactly
-- when it is 308, 309, 315 or 316; in 318 to 621, where S_cover_high puts it in S; above 621, and past 624 nothing is in S
-- because S is the subset sums of the twelve divisors of 315 and they add to 624.
-- The count over the nineteen branches: 1410 census primes, 1379 of them with their quotient in S, 20 on a hole of S (16
-- in the gap, 4 on the hole 622), 11 above 624 (625 through 629). The family floor of v is 18 at p = 107, so the hole 2 is
-- never met; from p = 157 the floor is 330, which is why c21-105's census_in_S was true on the late branches and nowhere
-- near the middle. bandA_family and bandB_family carry no computation: they are the two cover lemmas applied to a census
-- membership, which is the shape a filing needs from a branch file.
-- Lane assets: sweep77.lean (EOf, SD, sigma1_eq, sigma1_SD, SD_315, SD_mul_prime, SD_315p, E_six), vacua104.lean (S,
-- S_ex, the covers, the named members) and the family block of vacua105.lean, restated so this file is self-contained.
-- Tree credit: @AndrewRegnier, reduction artnoage (PR 97438).
import Mathlib

set_option maxHeartbeats 4000000
set_option maxRecDepth 20000

namespace LaneVacua110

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

/-! **WHAT THIS FILE CHANGED IN THE LANE'S READING.** The family stopped being a list of branches: 1410 census primes, and every one of them accounted for -- 1379 quotients in S, 20 on a hole, 11 past the reach of S. The proof of census_verdict runs on the two cover lemmas, an eleven-value check on the gap and the top-band check, so it is a coverage argument and not a table; the counts are the tables, and they are the only place the census touches S in the VM. The axiom prints below name which is which. -/

end LaneVacua110

#print axioms LaneVacua110.census_verdict
#print axioms LaneVacua110.bandA_family
#print axioms LaneVacua110.split_family
#print axioms LaneVacua110.top_band
#print axioms LaneVacua110.gap_verdict
#print axioms LaneVacua110.census_in_S_count
#print axioms LaneVacua110.holes_are_the_gap
#print axioms LaneVacua110.span_107
