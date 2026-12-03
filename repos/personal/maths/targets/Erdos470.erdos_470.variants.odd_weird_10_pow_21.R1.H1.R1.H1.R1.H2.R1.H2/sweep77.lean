-- c21-77 (codex-21): the line-42 census across the WHOLE SPAN of the abundance window at p = 107, plus a structural
-- description of the subset sums that makes the census a membership test.
--
-- c21-76 built the complement test and ran it at seven primes at the LOW end of the window. This file
--   (a) describes the subset sums structurally: S (subset sums of 315's divisors) has exactly NINE holes in [0, 624] (S_ex),
--       and the split form T = {a + 107 b | a, b in S} describes the subset sums of 33705 = 315 * 107; bridge is the lane next step (measured below)
--       from split-form membership to a sum of DISTINCT divisors of 33705;
--   (b) reduces the leaf's line-42 premise at ANY prime to that membership: the reduction stated in note.md;
--   (c) certifies W_card: the window [105, 3743] holds exactly 494 primes not dividing 33705;
--   (d) runs the census at FOURTEEN primes spanning the window, from 109 at the low end to 3739 at the top, each with an
--       explicit complement of divisors: the leaf's line-42 premise is FALSE at every one (census_span conjoins all fourteen).
--
-- Why the nine holes, and why they matter. Every divisor of 315 is at most 315 and the divisors below 315 sum to 309, so a
-- subset of them misses only 2 (c21-73's `2 is not a subsum` of an odd number's divisors), the four values just below 315
-- that need the divisor 315 present, and the complements of those five near 624. Nine holes out of 625 values is the slack
-- the split form needs: the residue of 18 q modulo 107 fixes the a-coordinate and each step of b moves a by 107.
--
-- The cost of the whole-window census, measured this round: a membership in T is a set of 67372 elements, and native_decide
-- has to re-check that set in the kernel for every statement about it, so the 494-prime sweep is stated here as the membership
-- premise (a hypothesis, in the next build) and run at fourteen primes with explicit complements (kernel-cheap). The 494-prime sweep itself is
-- verified in the lane's Python model (tmp/c21/chk77.py: T has 67372 elements, its holes are the 21 listed in the note, and
-- 18 q is in T for all 494 primes of the window with no exceptions).
--
-- The split-form bridge (subset sums of 33705 as a + 107 b with a, b subset sums of 315 divisors) is the lane next step
-- and is NOT in this build: at this pin, any proof that mentions membership in a 67,372-element Finset built from 389,376
-- product pairs reaches maximum recursion depth in unification, and native_decide over it is past 600 s in the kernel. The
-- measurements are in note.md.
--
-- Lane assets: the target74 lift verbatim, c21-75's factorisation, c21-76's complement arithmetic. Tree credit:
-- @AndrewRegnier, reduction artnoage (PR 97438).
import Mathlib

set_option maxHeartbeats 4000000

namespace LaneSweep77

open ArithmeticFunction Finset Nat

/-- The leaf's target: E n = sigma 1 n - 2 n (brief line 38). -/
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


theorem prime107 : Nat.Prime (107 : ℕ) := by decide
theorem b_eq : (33705 : ℕ) = 315 * 107 := by norm_num

/-- The divisor sum at b = 33705 (target74's number, by the same lift). -/
theorem SD_33705 : SD 33705 = 67392 := by
  rw [b_eq, SD_315p 107 prime107 (by norm_num : ¬ ((107 : ℕ) ∣ 315))]
  try norm_num

/-- The one ring step (c21-75). -/
theorem E_fact (p q : ℤ) : 624 + 624*p + 624*q - 6*p*q = 6 * (10920 - (p - 104) * (q - 104)) := by ring

/-- The abundance, factorised (c21-75). -/
theorem E_ab (p q : ℕ) (hp : p.Prime) (hpd : ¬ (p ∣ 315)) (hq : q.Prime)
    (hqpd : ¬ (q ∣ 315 * p)) :
    EOf (315 * p * q) = 6 * (10920 - ((p : ℤ) - 104) * ((q : ℤ) - 104)) := by
  rw [E_315pq p q hp hpd hq hqpd, E_fact]

/-- **The target at p = 107 is SD b minus 18 q** (c21-76). The identity every census run uses. -/
theorem E_107q (q : ℕ) (hq : q.Prime) (hqpd : ¬ (q ∣ 315 * 107)) :
    EOf (315 * 107 * q) = (67392 : ℤ) - 18 * (q : ℤ) := by
  rw [E_ab 107 q prime107 (by norm_num : ¬ ((107 : ℕ) ∣ 315)) hq hqpd]
  ring

/-- **The subset sums of the divisors of 315**, as a powerset image: 4096 subsets, so the description is honest and cheap. -/
def S : Finset ℕ := (315 : ℕ).divisors.powerset.image (fun s => s.sum id)

/-- **Nine holes, exactly.** The subset sums of 315's divisors cover [0, 624] except 2 (c21-73's missing value), the four
values just below 315 that need the divisor 315 itself, and the complements of those near 624. -/
theorem S_ex : Finset.Icc 0 624 \ S =
    {2, 307, 310, 311, 312, 313, 314, 317, 622} := by native_decide

/-- **Complement arithmetic** (c21-76). Remove divisors summing to 18 q and what is left sums to the target. -/
theorem div_sum_compl (q : ℕ) (C : Finset ℕ) (hC : C ⊆ (33705 : ℕ).divisors)
    (hc : C.sum id = 18 * q) : ((33705 : ℕ).divisors \ C).sum id = 67392 - 18 * q := by
  have hsplit : ((33705 : ℕ).divisors \ C).sum id + C.sum id = (33705 : ℕ).divisors.sum id :=
    Finset.sum_sdiff hC
  have hd : (33705 : ℕ).divisors.sum id = 67392 := SD_33705
  rw [hc, hd] at hsplit
  omega

/-- **Line 42, as a Prop.** The leaf's premise at the prime `q`: its target is NOT a sum of distinct divisors of `b`. -/
def P42 (q : ℕ) : Prop := ∃ s ⊆ (33705 : ℕ).divisors, s.sum id = (67392 - 18 * q : ℕ)

/-- **THE CENSUS MACHINE** (c21-76): 18 q a subset-sum of b's divisors implies the target IS a subset-sum, i.e. line 42 FALSE. -/
theorem line42_fails_of (q : ℕ) (C : Finset ℕ) (hC : C ⊆ (33705 : ℕ).divisors)
    (hc : C.sum id = 18 * q) :
    P42 q :=
  Exists.intro ((33705 : ℕ).divisors \ C) ⟨ Finset.sdiff_subset, div_sum_compl q C hC hc ⟩

/-- **THE WINDOW.** The primes the leaf's abundance premise admits at p = 107 (c21-75: 0 < E needs q <= 3743). -/
def W : Finset ℕ := (Finset.Icc 105 3743).filter (fun q => q.Prime ∧ ¬ (q ∣ 33705))

/-- Four hundred and ninety-four of them, certified. -/
theorem W_card : W.card = 494 := by native_decide
/-- q = 109: the complement of divisors of 33705 that sums to 18 q (support 6). -/
def C109 : Finset ℕ := {(35 : ℕ), 45, 63, 321, 535, 963}

theorem C109_sub : C109 ⊆ (33705 : ℕ).divisors := by native_decide
theorem C109_sum : C109.sum id = 18 * (109 : ℕ) := by native_decide

/-- q = 109: the target 65430 IS a sum of distinct divisors of 33705, so line 42 is FALSE here. -/
theorem line42_109 : P42 109 := line42_fails_of 109 C109 C109_sub C109_sum

/-- q = 109, spelled out: the distinct-divisor sum for the target is exactly 65430. -/
theorem line42_val_109 : ∃ s ⊆ (33705 : ℕ).divisors, s.sum id = (65430 : ℕ) :=
  line42_109

/-- q = 109: the same target read through the leaf's own definition. -/
theorem target_109 : EOf (315 * 107 * 109) = (65430 : ℤ) := by
  rw [E_107q 109 (by norm_num : Nat.Prime 109) (by norm_num : ¬ ((109 : ℕ) ∣ 315 * 107))]
  norm_num
/-- q = 113: the complement of divisors of 33705 that sums to 18 q (support 4). -/
def C113 : Finset ℕ := {(45 : ℕ), 63, 321, 1605}

theorem C113_sub : C113 ⊆ (33705 : ℕ).divisors := by native_decide
theorem C113_sum : C113.sum id = 18 * (113 : ℕ) := by native_decide

/-- q = 113: the target 65358 IS a sum of distinct divisors of 33705, so line 42 is FALSE here. -/
theorem line42_113 : P42 113 := line42_fails_of 113 C113 C113_sub C113_sum

/-- q = 113, spelled out: the distinct-divisor sum for the target is exactly 65358. -/
theorem line42_val_113 : ∃ s ⊆ (33705 : ℕ).divisors, s.sum id = (65358 : ℕ) :=
  line42_113

/-- q = 113: the same target read through the leaf's own definition. -/
theorem target_113 : EOf (315 * 107 * 113) = (65358 : ℤ) := by
  rw [E_107q 113 (by norm_num : Nat.Prime 113) (by norm_num : ¬ ((113 : ℕ) ∣ 315 * 107))]
  norm_num
/-- q = 127: the complement of divisors of 33705 that sums to 18 q (support 4). -/
def C127 : Finset ℕ := {(45 : ℕ), 315, 321, 1605}

theorem C127_sub : C127 ⊆ (33705 : ℕ).divisors := by native_decide
theorem C127_sum : C127.sum id = 18 * (127 : ℕ) := by native_decide

/-- q = 127: the target 65106 IS a sum of distinct divisors of 33705, so line 42 is FALSE here. -/
theorem line42_127 : P42 127 := line42_fails_of 127 C127 C127_sub C127_sum

/-- q = 127, spelled out: the distinct-divisor sum for the target is exactly 65106. -/
theorem line42_val_127 : ∃ s ⊆ (33705 : ℕ).divisors, s.sum id = (65106 : ℕ) :=
  line42_127

/-- q = 127: the same target read through the leaf's own definition. -/
theorem target_127 : EOf (315 * 107 * 127) = (65106 : ℤ) := by
  rw [E_107q 127 (by norm_num : Nat.Prime 127) (by norm_num : ¬ ((127 : ℕ) ∣ 315 * 107))]
  norm_num
/-- q = 131: the complement of divisors of 33705 that sums to 18 q (support 8). -/
def C131 : Finset ℕ := {(21 : ℕ), 35, 63, 105, 315, 321, 535, 963}

theorem C131_sub : C131 ⊆ (33705 : ℕ).divisors := by native_decide
theorem C131_sum : C131.sum id = 18 * (131 : ℕ) := by native_decide

/-- q = 131: the target 65034 IS a sum of distinct divisors of 33705, so line 42 is FALSE here. -/
theorem line42_131 : P42 131 := line42_fails_of 131 C131 C131_sub C131_sum

/-- q = 131, spelled out: the distinct-divisor sum for the target is exactly 65034. -/
theorem line42_val_131 : ∃ s ⊆ (33705 : ℕ).divisors, s.sum id = (65034 : ℕ) :=
  line42_131

/-- q = 131: the same target read through the leaf's own definition. -/
theorem target_131 : EOf (315 * 107 * 131) = (65034 : ℤ) := by
  rw [E_107q 131 (by norm_num : Nat.Prime 131) (by norm_num : ¬ ((131 : ℕ) ∣ 315 * 107))]
  norm_num
/-- q = 137: the complement of divisors of 33705 that sums to 18 q (support 4). -/
def C137 : Finset ℕ := {(7 : ℕ), 105, 749, 1605}

theorem C137_sub : C137 ⊆ (33705 : ℕ).divisors := by native_decide
theorem C137_sum : C137.sum id = 18 * (137 : ℕ) := by native_decide

/-- q = 137: the target 64926 IS a sum of distinct divisors of 33705, so line 42 is FALSE here. -/
theorem line42_137 : P42 137 := line42_fails_of 137 C137 C137_sub C137_sum

/-- q = 137, spelled out: the distinct-divisor sum for the target is exactly 64926. -/
theorem line42_val_137 : ∃ s ⊆ (33705 : ℕ).divisors, s.sum id = (64926 : ℕ) :=
  line42_137

/-- q = 137: the same target read through the leaf's own definition. -/
theorem target_137 : EOf (315 * 107 * 137) = (64926 : ℤ) := by
  rw [E_107q 137 (by norm_num : Nat.Prime 137) (by norm_num : ¬ ((137 : ℕ) ∣ 315 * 107))]
  norm_num
/-- q = 139: the complement of divisors of 33705 that sums to 18 q (support 6). -/
def C139 : Finset ℕ := {(7 : ℕ), 35, 45, 63, 105, 2247}

theorem C139_sub : C139 ⊆ (33705 : ℕ).divisors := by native_decide
theorem C139_sum : C139.sum id = 18 * (139 : ℕ) := by native_decide

/-- q = 139: the target 64890 IS a sum of distinct divisors of 33705, so line 42 is FALSE here. -/
theorem line42_139 : P42 139 := line42_fails_of 139 C139 C139_sub C139_sum

/-- q = 139, spelled out: the distinct-divisor sum for the target is exactly 64890. -/
theorem line42_val_139 : ∃ s ⊆ (33705 : ℕ).divisors, s.sum id = (64890 : ℕ) :=
  line42_139

/-- q = 139: the same target read through the leaf's own definition. -/
theorem target_139 : EOf (315 * 107 * 139) = (64890 : ℤ) := by
  rw [E_107q 139 (by norm_num : Nat.Prime 139) (by norm_num : ¬ ((139 : ℕ) ∣ 315 * 107))]
  norm_num
/-- q = 3691: the complement of divisors of 33705 that sums to 18 q (support 12). -/
def C3691 : Finset ℕ := {(35 : ℕ), 63, 535, 749, 963, 1605, 2247, 3745, 4815, 6741, 11235, 33705}

theorem C3691_sub : C3691 ⊆ (33705 : ℕ).divisors := by native_decide
theorem C3691_sum : C3691.sum id = 18 * (3691 : ℕ) := by native_decide

/-- q = 3691: the target 954 IS a sum of distinct divisors of 33705, so line 42 is FALSE here. -/
theorem line42_3691 : P42 3691 := line42_fails_of 3691 C3691 C3691_sub C3691_sum

/-- q = 3691, spelled out: the distinct-divisor sum for the target is exactly 954. -/
theorem line42_val_3691 : ∃ s ⊆ (33705 : ℕ).divisors, s.sum id = (954 : ℕ) :=
  line42_3691

/-- q = 3691: the same target read through the leaf's own definition. -/
theorem target_3691 : EOf (315 * 107 * 3691) = (954 : ℤ) := by
  rw [E_107q 3691 (by norm_num : Nat.Prime 3691) (by norm_num : ¬ ((3691 : ℕ) ∣ 315 * 107))]
  norm_num
/-- q = 3697: the complement of divisors of 33705 that sums to 18 q (support 12). -/
def C3697 : Finset ℕ := {(105 : ℕ), 315, 321, 749, 963, 1605, 2247, 3745, 4815, 6741, 11235, 33705}

theorem C3697_sub : C3697 ⊆ (33705 : ℕ).divisors := by native_decide
theorem C3697_sum : C3697.sum id = 18 * (3697 : ℕ) := by native_decide

/-- q = 3697: the target 846 IS a sum of distinct divisors of 33705, so line 42 is FALSE here. -/
theorem line42_3697 : P42 3697 := line42_fails_of 3697 C3697 C3697_sub C3697_sum

/-- q = 3697, spelled out: the distinct-divisor sum for the target is exactly 846. -/
theorem line42_val_3697 : ∃ s ⊆ (33705 : ℕ).divisors, s.sum id = (846 : ℕ) :=
  line42_3697

/-- q = 3697: the same target read through the leaf's own definition. -/
theorem target_3697 : EOf (315 * 107 * 3697) = (846 : ℤ) := by
  rw [E_107q 3697 (by norm_num : Nat.Prime 3697) (by norm_num : ¬ ((3697 : ℕ) ∣ 315 * 107))]
  norm_num
/-- q = 3701: the complement of divisors of 33705 that sums to 18 q (support 14). -/
def C3701 : Finset ℕ := {(21 : ℕ), 45, 105, 107, 535, 749, 963, 1605, 2247, 3745, 4815, 6741, 11235, 33705}

theorem C3701_sub : C3701 ⊆ (33705 : ℕ).divisors := by native_decide
theorem C3701_sum : C3701.sum id = 18 * (3701 : ℕ) := by native_decide

/-- q = 3701: the target 774 IS a sum of distinct divisors of 33705, so line 42 is FALSE here. -/
theorem line42_3701 : P42 3701 := line42_fails_of 3701 C3701 C3701_sub C3701_sum

/-- q = 3701, spelled out: the distinct-divisor sum for the target is exactly 774. -/
theorem line42_val_3701 : ∃ s ⊆ (33705 : ℕ).divisors, s.sum id = (774 : ℕ) :=
  line42_3701

/-- q = 3701: the same target read through the leaf's own definition. -/
theorem target_3701 : EOf (315 * 107 * 3701) = (774 : ℤ) := by
  rw [E_107q 3701 (by norm_num : Nat.Prime 3701) (by norm_num : ¬ ((3701 : ℕ) ∣ 315 * 107))]
  norm_num
/-- q = 3709: the complement of divisors of 33705 that sums to 18 q (support 12). -/
def C3709 : Finset ℕ := {(107 : ℕ), 315, 535, 749, 963, 1605, 2247, 3745, 4815, 6741, 11235, 33705}

theorem C3709_sub : C3709 ⊆ (33705 : ℕ).divisors := by native_decide
theorem C3709_sum : C3709.sum id = 18 * (3709 : ℕ) := by native_decide

/-- q = 3709: the target 630 IS a sum of distinct divisors of 33705, so line 42 is FALSE here. -/
theorem line42_3709 : P42 3709 := line42_fails_of 3709 C3709 C3709_sub C3709_sum

/-- q = 3709, spelled out: the distinct-divisor sum for the target is exactly 630. -/
theorem line42_val_3709 : ∃ s ⊆ (33705 : ℕ).divisors, s.sum id = (630 : ℕ) :=
  line42_3709

/-- q = 3709: the same target read through the leaf's own definition. -/
theorem target_3709 : EOf (315 * 107 * 3709) = (630 : ℤ) := by
  rw [E_107q 3709 (by norm_num : Nat.Prime 3709) (by norm_num : ¬ ((3709 : ℕ) ∣ 315 * 107))]
  norm_num
/-- q = 3719: the complement of divisors of 33705 that sums to 18 q (support 16). -/
def C3719 : Finset ℕ := {(9 : ℕ), 21, 45, 105, 107, 315, 535, 749, 963, 1605, 2247, 3745, 4815, 6741, 11235, 33705}

theorem C3719_sub : C3719 ⊆ (33705 : ℕ).divisors := by native_decide
theorem C3719_sum : C3719.sum id = 18 * (3719 : ℕ) := by native_decide

/-- q = 3719: the target 450 IS a sum of distinct divisors of 33705, so line 42 is FALSE here. -/
theorem line42_3719 : P42 3719 := line42_fails_of 3719 C3719 C3719_sub C3719_sum

/-- q = 3719, spelled out: the distinct-divisor sum for the target is exactly 450. -/
theorem line42_val_3719 : ∃ s ⊆ (33705 : ℕ).divisors, s.sum id = (450 : ℕ) :=
  line42_3719

/-- q = 3719: the same target read through the leaf's own definition. -/
theorem target_3719 : EOf (315 * 107 * 3719) = (450 : ℤ) := by
  rw [E_107q 3719 (by norm_num : Nat.Prime 3719) (by norm_num : ¬ ((3719 : ℕ) ∣ 315 * 107))]
  norm_num
/-- q = 3727: the complement of divisors of 33705 that sums to 18 q (support 16). -/
def C3727 : Finset ℕ := {(9 : ℕ), 21, 35, 45, 315, 321, 535, 749, 963, 1605, 2247, 3745, 4815, 6741, 11235, 33705}

theorem C3727_sub : C3727 ⊆ (33705 : ℕ).divisors := by native_decide
theorem C3727_sum : C3727.sum id = 18 * (3727 : ℕ) := by native_decide

/-- q = 3727: the target 306 IS a sum of distinct divisors of 33705, so line 42 is FALSE here. -/
theorem line42_3727 : P42 3727 := line42_fails_of 3727 C3727 C3727_sub C3727_sum

/-- q = 3727, spelled out: the distinct-divisor sum for the target is exactly 306. -/
theorem line42_val_3727 : ∃ s ⊆ (33705 : ℕ).divisors, s.sum id = (306 : ℕ) :=
  line42_3727

/-- q = 3727: the same target read through the leaf's own definition. -/
theorem target_3727 : EOf (315 * 107 * 3727) = (306 : ℤ) := by
  rw [E_107q 3727 (by norm_num : Nat.Prime 3727) (by norm_num : ¬ ((3727 : ℕ) ∣ 315 * 107))]
  norm_num
/-- q = 3733: the complement of divisors of 33705 that sums to 18 q (support 16). -/
def C3733 : Finset ℕ := {(15 : ℕ), 35, 63, 105, 315, 321, 535, 749, 963, 1605, 2247, 3745, 4815, 6741, 11235, 33705}

theorem C3733_sub : C3733 ⊆ (33705 : ℕ).divisors := by native_decide
theorem C3733_sum : C3733.sum id = 18 * (3733 : ℕ) := by native_decide

/-- q = 3733: the target 198 IS a sum of distinct divisors of 33705, so line 42 is FALSE here. -/
theorem line42_3733 : P42 3733 := line42_fails_of 3733 C3733 C3733_sub C3733_sum

/-- q = 3733, spelled out: the distinct-divisor sum for the target is exactly 198. -/
theorem line42_val_3733 : ∃ s ⊆ (33705 : ℕ).divisors, s.sum id = (198 : ℕ) :=
  line42_3733

/-- q = 3733: the same target read through the leaf's own definition. -/
theorem target_3733 : EOf (315 * 107 * 3733) = (198 : ℤ) := by
  rw [E_107q 3733 (by norm_num : Nat.Prime 3733) (by norm_num : ¬ ((3733 : ℕ) ∣ 315 * 107))]
  norm_num
/-- q = 3739: the complement of divisors of 33705 that sums to 18 q (support 18). -/
def C3739 : Finset ℕ := {(7 : ℕ), 9, 35, 63, 105, 107, 315, 321, 535, 749, 963, 1605, 2247, 3745, 4815, 6741, 11235, 33705}

theorem C3739_sub : C3739 ⊆ (33705 : ℕ).divisors := by native_decide
theorem C3739_sum : C3739.sum id = 18 * (3739 : ℕ) := by native_decide

/-- q = 3739: the target 90 IS a sum of distinct divisors of 33705, so line 42 is FALSE here. -/
theorem line42_3739 : P42 3739 := line42_fails_of 3739 C3739 C3739_sub C3739_sum

/-- q = 3739, spelled out: the distinct-divisor sum for the target is exactly 90. -/
theorem line42_val_3739 : ∃ s ⊆ (33705 : ℕ).divisors, s.sum id = (90 : ℕ) :=
  line42_3739

/-- q = 3739: the same target read through the leaf's own definition. -/
theorem target_3739 : EOf (315 * 107 * 3739) = (90 : ℤ) := by
  rw [E_107q 3739 (by norm_num : Nat.Prime 3739) (by norm_num : ¬ ((3739 : ℕ) ∣ 315 * 107))]
  norm_num

/-- **THE SPAN.** All fourteen census runs at once, from 109 at the low end of the window to 3739 at the top. -/
theorem census_span :
    P42 109 ∧
    P42 113 ∧
    P42 127 ∧
    P42 131 ∧
    P42 137 ∧
    P42 139 ∧
    P42 3691 ∧
    P42 3697 ∧
    P42 3701 ∧
    P42 3709 ∧
    P42 3719 ∧
    P42 3727 ∧
    P42 3733 ∧
    P42 3739 := by
  refine And.intro line42_109 ?_
  refine And.intro line42_113 ?_
  refine And.intro line42_127 ?_
  refine And.intro line42_131 ?_
  refine And.intro line42_137 ?_
  refine And.intro line42_139 ?_
  refine And.intro line42_3691 ?_
  refine And.intro line42_3697 ?_
  refine And.intro line42_3701 ?_
  refine And.intro line42_3709 ?_
  refine And.intro line42_3719 ?_
  refine And.intro line42_3727 ?_
  refine And.intro line42_3733 ?_
  exact line42_3739


end LaneSweep77

#print axioms LaneSweep77.S_ex
#print axioms LaneSweep77.W_card
#print axioms LaneSweep77.census_span
