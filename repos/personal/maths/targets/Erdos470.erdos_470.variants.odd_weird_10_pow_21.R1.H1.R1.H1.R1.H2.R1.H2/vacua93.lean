-- # c21-93: THE p = 151 BRANCH, CLOSED IN THE LEAF'S OWN LANGUAGE, AND THE LOW BAND ALL BUT VANISHES
--
-- Leaf: Erdos470.erdos_470.variants.odd_weird_10_pow_21.R1.H1.R1.H1.R1.H2.R1.H2 (lefttosolve.com).
--
-- c21-84 to c21-92 closed the two surviving branches, the tail, and p = 107, 109, 113, 127, 131, 137, 139 of the 315
-- family in the brief's own words. This round takes the next clean branch off sweep81's census map:
-- b = 47565 = 315 * 151, whose window is 31 primes (157 <= q <= 331) and keeps shrinking as p grows -- 64 at p = 131,
-- 51 at 137, 46 at 139. The target is E = 94848 - 282 q (El_151), the proper divisors of b sum to 47283 (Pl_47565), and
-- the leaf's G at this b is 6 (Gl_47565, the gcd of 94848 and 95130) against the target's coefficient 282 = 6p - 624,
-- which is 47 times it (coef_div_Gl): the pair is distinct here, as at p = 113, 127, 131, 137, and equal only at
-- p = 107, 109, 139, 149.
-- TWO SHAPES THIS ROUND SHOWS OFF. (1) THE LOW BAND IS DYING OUT: bandA, which carried 21 primes at p = 131 and 12 at
-- 139, carries TWO here -- f = (282 q) / 151 is already in [293 , 304] at the first two window primes -- and bandB, in the
-- high cover, takes the remaining 28 and runs to the top of the window, so there is no fourth part in the partition.
-- (2) A GAP PRIME CAN NEED A NAMED MEMBERSHIP LEMMA: at q = 167, f = 311 lies in the hole-streak around 315 (the values
-- that require the divisor 315 itself, which S_ex lists as holes), so neither cover reaches the split and it rides on
-- b = 309, which the cover block proves by name: 435 + 151 * 309 = 47094 = 282 * 167, with 435 in the high cover.
-- The rest is c21-88's machine, retargeted: the residue 2, the only hole of S below 151, is shifted to a = 153 with b
-- down by one, a case that is live at q = 317 (r = 2, f = 592). THE TOP BAND IS EMPTY at this p (top_band_empty:
-- 282 * 331 = 93342 falls short of 94224 = 151 * 624), continuing the alternating pattern c21-91 and c21-92 pinned down.
-- part_sum certifies 2 + 1 + 28 = 31 is the whole window.
-- Pl, Rl, Gl, El, Line42 are brief lines 39-42 verbatim; line42_bridge carries the census across the cast,
-- premise42_fails_on_the_window gives the leaf's line-42 premise FALSE at EVERY prime of the window, and
-- branch151_vacuous is the branch verdict.
-- Lane assets: sweep77.lean (the generic 315 machinery) and vacua92.lean (the covers, the split bridge, the window
-- lemma, and the named members in_S_308 / in_S_309 / in_S_315 / in_S_316), restated here so this file is self-contained
-- over Mathlib.
-- Tree credit: @AndrewRegnier, reduction artnoage (PR 97438).

import Mathlib

set_option maxHeartbeats 4000000

namespace LaneVacua93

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


/-- The prime of the branch, and the b it fixes. -/
theorem prime151 : Nat.Prime (151 : ℕ) := by decide
theorem b_eq : (47565 : ℕ) = 315 * 151 := by norm_num

/-- The divisor sum at b = 47565 (the same lift as sweep77's SD_315). -/
theorem SD_47565 : SD 47565 = 94848 := by
  rw [b_eq, SD_315p 151 prime151 (by norm_num : ¬ ((151 : ℕ) ∣ 315))]
  try norm_num

/-- The one ring step (c21-75). -/
theorem E_fact (p q : ℤ) : 624 + 624*p + 624*q - 6*p*q = 6 * (10920 - (p - 104) * (q - 104)) := by ring

/-- The abundance, factorised (c21-75). -/
theorem E_ab (p q : ℕ) (hp : p.Prime) (hpd : ¬ (p ∣ 315)) (hq : q.Prime)
    (hqpd : ¬ (q ∣ 315 * p)) :
    EOf (315 * p * q) = 6 * (10920 - ((p : ℤ) - 104) * ((q : ℤ) - 104)) := by
  rw [E_315pq p q hp hpd hq hqpd, E_fact]

/-- **The target at p = 151 is SD b minus 282 q.** The identity every census run uses. -/
theorem E_151q (q : ℕ) (hq : q.Prime) (hqpd : ¬ (q ∣ 315 * 151)) :
    EOf (315 * 151 * q) = (94848 : ℤ) - 282 * (q : ℤ) := by
  rw [E_ab 151 q prime151 (by norm_num : ¬ ((151 : ℕ) ∣ 315)) hq hqpd]
  ring

/-- **The subset sums of the divisors of 315**, as a powerset image: 4096 subsets, so the description is honest and cheap. -/
def S : Finset ℕ := (315 : ℕ).divisors.powerset.image (fun s => s.sum id)

/-- **Nine holes, exactly.** The subset sums of 315's divisors cover [0, 624] except 2, the values just below 315 that
need the divisor 315 itself, and the complements of those near 624. -/
theorem S_ex : Finset.Icc 0 624 \ S =
    {2, 307, 310, 311, 312, 313, 314, 317, 622} := by native_decide

/-- **Complement arithmetic** (c21-76). Remove divisors summing to 282 q and what is left sums to the target. -/
theorem div_sum_compl (q : ℕ) (C : Finset ℕ) (hC : C ⊆ (47565 : ℕ).divisors)
    (hc : C.sum id = 282 * q) : ((47565 : ℕ).divisors \ C).sum id = 94848 - 282 * q := by
  have hsplit : ((47565 : ℕ).divisors \ C).sum id + C.sum id = (47565 : ℕ).divisors.sum id :=
    Finset.sum_sdiff hC
  have hd : (47565 : ℕ).divisors.sum id = 94848 := SD_47565
  rw [hc, hd] at hsplit
  omega

/-- **Line 42, as a Prop.** The leaf's premise at the prime q: its target is NOT a sum of distinct divisors of b. -/
def P42 (q : ℕ) : Prop := ∃ s ⊆ (47565 : ℕ).divisors, s.sum id = (94848 - 282 * q : ℕ)

/-- **THE CENSUS MACHINE** (c21-76): 282 q a subset-sum of b's divisors implies the target IS a subset-sum, i.e. line 42 FALSE. -/
theorem line42_fails_of (q : ℕ) (C : Finset ℕ) (hC : C ⊆ (47565 : ℕ).divisors)
    (hc : C.sum id = 282 * q) :
    P42 q :=
  Exists.intro ((47565 : ℕ).divisors \ C) ⟨ Finset.sdiff_subset, div_sum_compl q C hC hc ⟩

/-- **THE WINDOW.** The primes the leaf's abundance premise admits at p = 151 (0 < E needs 282 q < 94848, i.e. q <= 336). -/
def W : Finset ℕ := (Finset.Icc 157 331).filter (fun q => q.Prime ∧ ¬ (q ∣ 47565))

/-- Thirty-one of them, certified: the window keeps shrinking as p grows (64 at p = 131, 51 at 137, 46 at 139). -/
theorem W_card : W.card = 31 := by native_decide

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

/-- **Membership by size.** Below 151 the only hole is 2, and 2 is exactly the residue the bands shift away from. -/
theorem mem_S_small {n : ℕ} (h : n ≤ 108) (h2 : n ≠ 2) : n ∈ S := by
  by_cases h0 : n = 0
  · rw [h0]; exact zero_in_S
  · by_cases h1 : n = 1
    · rw [h1]; exact one_in_S
    · exact S_cover_low (Finset.mem_Icc.mpr ⟨ by omega, by omega ⟩)


/-- **Divisibility is enough** to be a divisor of 47565: the definition unfolds to a filter. -/
theorem mem_divs (y : ℕ) (h : y ∣ 47565) : y ∈ (47565 : ℕ).divisors := by
  have hpos : 0 < y := Nat.pos_of_dvd_of_pos h (by omega)
  show y ∈ (Finset.Icc 1 47565).filter (fun x => x ∣ 47565)
  exact Finset.mem_filter.mpr ⟨ Finset.mem_Icc.mpr ⟨ hpos, Nat.le_of_dvd (by omega) h ⟩, h ⟩

/-- Divisors of 315 are divisors of 47565 (151 * 315). -/
theorem divs315_sub : (315 : ℕ).divisors ⊆ (47565 : ℕ).divisors := by
  refine Finset.subset_iff.mpr (fun d hd => ?_)
  have hdle : d ∣ 315 := Nat.dvd_of_mem_divisors hd
  have h315 : (315 : ℕ) ∣ 47565 := ⟨ 151, by norm_num ⟩
  have h34 : d ∣ 47565 := Nat.dvd_trans hdle h315
  have hpos : 0 < d := Nat.pos_of_dvd_of_pos hdle (by omega)
  show d ∈ (Finset.Icc 1 47565).filter (fun x => x ∣ 47565)
  exact Finset.mem_filter.mpr ⟨ Finset.mem_Icc.mpr ⟨ hpos, Nat.le_of_dvd (by omega) h34 ⟩, h34 ⟩

/-- **151 times a divisor of 315 divides 47565.** -/
theorem div_mul151 (d : ℕ) (hd : d ∣ 315) : (151 * d) ∣ 47565 := by
  obtain ⟨ k, hk ⟩ := hd
  exact ⟨ k, by rw [show (47565 : ℕ) = 151 * 315 by ring, hk]; ring ⟩

/-- **The two halves of a split subset** sit inside the divisors of 47565. -/
theorem split_sub (A B : Finset ℕ) (hA : A ⊆ (315 : ℕ).divisors) (hB : B ⊆ (315 : ℕ).divisors) :
    (B.image (fun x => 151 * x)) ∪ A ⊆ (47565 : ℕ).divisors := by
  refine Finset.subset_iff.mpr (fun y hy => ?_)
  rcases Finset.mem_union.mp hy with hy | hy
  · obtain ⟨ d, hd, rfl ⟩ := (Finset.mem_image (s := B) (f := fun x => 151 * x)).mp hy
    exact mem_divs _ (div_mul151 d (Nat.dvd_of_mem_divisors (hB hd)))
  · exact mem_divs _ (Nat.dvd_trans (Nat.dvd_of_mem_divisors (hA hy)) ⟨ 151, by norm_num ⟩)

/-- **The halves are disjoint:** a multiple of 151 cannot divide 315, and every divisor of 315 does. -/
theorem disj315 (A B : Finset ℕ) (hA : A ⊆ (315 : ℕ).divisors) (hB : B ⊆ (315 : ℕ).divisors) :
    Disjoint (B.image (fun x => 151 * x)) A := by
  apply Finset.disjoint_left.mpr
  intro y hy1 hy2
  obtain ⟨ d, hd, hy ⟩ := (Finset.mem_image (s := B) (f := fun x => 151 * x)).mp hy1
  have hb : (151 : ℕ) ∣ y := ⟨ d, hy.symm ⟩
  have hd' : y ∣ 315 := Nat.dvd_of_mem_divisors (hA hy2)
  exact absurd (Nat.dvd_trans hb hd') (by norm_num : ¬ ((151 : ℕ) ∣ 315))

/-- **151 times a subset sum of 315's divisors.** -/
theorem sum_image_mul (B : Finset ℕ) : (B.image (fun x => 151 * x)).sum id = 151 * B.sum id := by
  rw [Finset.sum_image]
  · simp only [id_eq, Finset.mul_sum]
  · exact fun x _ y _ h => Nat.eq_of_mul_eq_mul_left (by decide : 0 < (151 : ℕ)) h

/-- **SPLIT FORM: the sum of a split subset.** -/
theorem split_sum (A B : Finset ℕ) (hA : A ⊆ (315 : ℕ).divisors) (hB : B ⊆ (315 : ℕ).divisors) :
    ((B.image (fun x => 151 * x)) ∪ A).sum id = 151 * B.sum id + A.sum id := by
  rw [Finset.sum_union (disj315 A B hA hB), sum_image_mul]


-- divisors, makes 282 q a subset sum of 47565's divisors, hence makes the leaf's line-42 premise FALSE.
set_option maxRecDepth 12000 in theorem S_mem (n : ℕ) : n ∈ S <-> ∃ s ∈ (315 : ℕ).divisors.powerset, s.sum id = n := Finset.mem_image

theorem split_to_P42 {q a b : ℕ} (ha : a ∈ S) (hb : b ∈ S) (h : a + 151 * b = 282 * q) : P42 q := by
  obtain ⟨ A, hA, hAs ⟩ := (S_mem a).mp ha
  obtain ⟨ B, hB, hBs ⟩ := (S_mem b).mp hb
  have hA2 : A ⊆ (315 : ℕ).divisors := Finset.mem_powerset.mp hA
  have hB2 : B ⊆ (315 : ℕ).divisors := Finset.mem_powerset.mp hB
  refine line42_fails_of q ((B.image (fun x => 151 * x)) ∪ A) (split_sub A B hA2 hB2) ?_
  rw [split_sum A B hA2 hB2, hBs, hAs]
  omega


theorem mem_W {q : ℕ} (hq : q ∈ W) : 157 ≤ q ∧ q ≤ 331 ∧ q.Prime ∧ ¬ (q ∣ 47565) := by
  set_option maxRecDepth 12000 in
  have hf := (Finset.mem_filter (s := Finset.Icc 157 331)
    (p := fun q => q.Prime ∧ ¬ (q ∣ 47565))).mp hq
  have hi := Finset.mem_Icc.mp hf.1
  exact ⟨ hi.1, hi.2, hf.2.1, hf.2.2 ⟩

/-- **Membership below 151.** The only hole of S below 151 is 2, and 2 is exactly the residue the bands shift away from. -/
theorem mem_S_151 {n : ℕ} (h : n ≤ 150) (h2 : n ≠ 2) : n ∈ S := by
  by_cases h0 : n = 0
  · rw [h0]; exact zero_in_S
  · by_cases h1 : n = 1
    · rw [h1]; exact one_in_S
    · exact S_cover_low (Finset.mem_Icc.mpr ⟨ by omega, by omega ⟩)

/-- **BAND A: the 2 primes q <= 163.** The low-cover band has all but vanished here (it carried 21 primes at p = 131
and 12 at 139): f = (282 q) / 151 is already in [293 , 304] at the first two window primes. Symbolic as ever, with the
residue 2 shifted to a = 153 and b down by one. -/
theorem bandA {q : ℕ} (hq : q ∈ W) (hup : q ≤ 163) :
    ∃ a b , a ∈ S ∧ b ∈ S ∧ 282 * q = a + 151 * b := by
  have hW := mem_W hq
  have h157 := hW.1
  have h331 := hW.2.1
  set r := (282 * q) % 151
  set f := (282 * q) / 151
  have hdiv : 151 * f + r = 282 * q := Nat.div_add_mod (282 * q) 151
  have hrle : r < 151 := Nat.mod_lt (282 * q) (by omega : 0 < (151 : ℕ))
  by_cases hr2 : r = 2
  · refine ⟨ 153 , f - 1 , S_cover_low (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , S_cover_low (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , ?_ ⟩
    rw [hr2] at hdiv
    omega
  · refine ⟨ r , f , mem_S_151 (by omega) hr2 , S_cover_low (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , ?_ ⟩
    omega

/-- **BAND B: the 28 primes 171 <= q <= 331**, and 331 is the top of the window, so bandB runs to the end: the top band
is empty at this p (see below). The shift case is live: q = 317 has r = 2 and f = 592. -/
theorem bandB {q : ℕ} (hq : q ∈ W) (hlo : 171 ≤ q) (hhi : q ≤ 331) :
    ∃ a b , a ∈ S ∧ b ∈ S ∧ 282 * q = a + 151 * b := by
  have hW := mem_W hq
  set r := (282 * q) % 151
  set f := (282 * q) / 151
  have hdiv : 151 * f + r = 282 * q := Nat.div_add_mod (282 * q) 151
  have hrle : r < 151 := Nat.mod_lt (282 * q) (by omega : 0 < (151 : ℕ))
  by_cases hr2 : r = 2
  · refine ⟨ 153 , f - 1 , S_cover_low (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , S_cover_high (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , ?_ ⟩
    rw [hr2] at hdiv
    omega
  · refine ⟨ r , f , mem_S_151 (by omega) hr2 , S_cover_high (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , ?_ ⟩
    omega

/-- **THE TOP BAND IS EMPTY HERE**, continuing the alternating pattern c21-91 and c21-92 pinned down (full at 127 in
the high cover, empty at 131, full at 137 in the low cover, empty at 139, empty here): its a would be 282 q - 94224 with
94224 = 151 * 624, and the window's own top prime gives 282 * 331 = 93342, which falls short. -/
theorem top_band_empty : (282 * 331 : ℕ) < 94224 := by norm_num

/-- **The one gap prime, 167, needs a NAMED membership lemma.** Its f = (282 * 167) / 151 = 311 sits in the hole-streak
around 315 -- the values that require the divisor 315 itself, which S_ex lists as holes -- so NEITHER cover reaches it,
and the split has to ride on b = 309, which the cover block proves by name (in_S_309): 435 + 151 * 309 = 47094 =
282 * 167, with 435 in the high cover. -/
theorem gap1 : ∀ q ∈ Finset.Icc 164 170 , q.Prime → q = 167 := by native_decide
theorem split_167 : ∃ a b , a ∈ S ∧ b ∈ S ∧ 282 * 167 = a + 151 * b :=
  ⟨ 435 , 309 , S_cover_high (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , in_S_309 , by norm_num ⟩

theorem split_c167 {q : ℕ} (h : q = 167) : ∃ a b , a ∈ S ∧ b ∈ S ∧ 282 * q = a + 151 * b := by
  rw [h]
  exact split_167

/-- **EVERY WINDOW PRIME SPLITS.** Two bands and one gap prime; bandB runs to the top of the window. -/
theorem split_of_window {q : ℕ} (hq : q ∈ W) :
    ∃ a b , a ∈ S ∧ b ∈ S ∧ 282 * q = a + 151 * b := by
  have hW := mem_W hq
  have h157 := hW.1
  have h331 := hW.2.1
  have hp := hW.2.2.1
  by_cases hA : q ≤ 163
  · exact bandA hq hA
  · by_cases hG1 : q ≤ 170
    · have he := gap1 q (Finset.mem_Icc.mpr ⟨ by omega , hG1 ⟩) hp
      exact split_c167 he
    · exact bandB hq (by omega) (by omega)

/-- **THE 31-PRIME SWEEP: the leaf's line-42 premise is FALSE at every prime of the window at p = 151.** -/
theorem line42_throughout (q : ℕ) (hq : q ∈ W) : P42 q := by
  obtain ⟨ a , b , ha , hb , h ⟩ := split_of_window hq
  exact split_to_P42 ha hb h.symm

/-- The premise itself, negated: the b = 47565 branch has nothing to work with anywhere in its own abundance window. -/
theorem leaf42_false_throughout (q : ℕ) (hq : q ∈ W) : ¬ (¬ (P42 q)) :=
  fun h => h (line42_throughout q hq)

/-- **The partition is certified:** 2 + 1 + 28 = 31. bandB carries the window to its top, which is why there is no
fourth part: the window's top prime IS bandB's top. -/
theorem partA : (W.filter (fun q => q ≤ 163)).card = 2 := by native_decide
theorem partG1 : (W.filter (fun q => 164 ≤ q ∧ q ≤ 170)).card = 1 := by native_decide
theorem partB : (W.filter (fun q => 171 ≤ q)).card = 28 := by native_decide
theorem part_sum : 2 + 1 + 28 = 31 := by omega

-- ============================================================================
-- THE LEAF'S BRIEF, LINES 39-42, VERBATIM, AT b = 47565 (the p = 151 branch)
-- ============================================================================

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

/-- The proper-divisor sum of 47565, computed: 47283. -/
theorem Psum_47565 : ∑ d ∈ (47565 : ℕ).properDivisors, d = 47283 := by native_decide

/-- **The Z reading of the proper-divisor sum** (cover82's PZ_cast, the shape that keeps numerals out of the kernel's
recursion path; c21-87 lost a cycle to that trap). -/
theorem PZ_cast (n : ℕ) : (∑ d ∈ n.properDivisors, (d : ℤ)) = ((∑ d ∈ n.properDivisors, d : ℕ) : ℤ) := by
  rw [Nat.cast_sum]

/-- **The leaf's P at b = 47565 is 47283.** -/
theorem Pl_47565 : Pl 47565 = (47283 : ℤ) := by
  show (∑ d ∈ (47565 : ℕ).properDivisors, (d : ℤ)) = _
  rw [PZ_cast]
  exact_mod_cast Psum_47565

/-- **The leaf's G at b = 47565 is 6** (the gcd of 94848 and 95130), against the target's coefficient 282 = 6p - 624,
which is 47 times it. The pair is distinct here, as at p = 113, 127, 131, 137, and equal only at 107, 109, 139, 149. -/
theorem Gl_47565 : Gl 47565 = (6 : ℤ) := by
  show (Nat.gcd (sigma 1 47565) (2 * 47565) : ℤ) = _
  exact_mod_cast (by native_decide : Nat.gcd (sigma 1 47565) (2 * 47565) = 6)
theorem coef_div_Gl : (282 : ℤ) = 47 * Gl 47565 := by
  rw [Gl_47565]
  norm_num

/-- **The leaf's target E at b = 47565**, from the branch's closed form. -/
theorem El_151 (q : ℕ) (hq : q.Prime) (hqpd : ¬ (q ∣ 315 * 151)) :
    El 47565 q = (94848 : ℤ) - 282 * (q : ℤ) := by
  show EOf (47565 * q) = _
  rw [show (47565 : ℕ) * q = 315 * 151 * q from by rw [b_eq], E_151q q hq hqpd]

/-- **THE BRIDGE.** The brief's line-42 premise at b = 47565 IS the arithmetic statement the census runs, so the
kernel-checked Nat results say what the brief says. -/
theorem line42_bridge (q : ℕ) (hq : q.Prime) (hqpd : ¬ (q ∣ 315 * 151)) (hbound : 282 * q ≤ 94848) :
    Line42 47565 q ↔ ¬ ∃ s ⊆ (47565 : ℕ).divisors, s.sum id = 94848 - 282 * q := by
  have hE : El 47565 q = (94848 : ℤ) - 282 * (q : ℤ) := El_151 q hq hqpd
  have hcast : ((94848 - 282 * q : ℕ) : ℤ) = (94848 : ℤ) - 282 * (q : ℤ) := Nat.cast_sub hbound
  constructor
  · intro h ⟨ s, hs, hsum ⟩
    exact h ⟨ s, hs, by
      rw [hE, ← Nat.cast_sum]
      rw [show (∑ d ∈ s, d) = 94848 - 282 * q from hsum]
      exact hcast ⟩
  · intro h ⟨ s, hs, hsum ⟩
    refine h ⟨ s, hs, ?_ ⟩
    rw [← Nat.cast_sum, hE] at hsum
    rw [← hcast] at hsum
    exact Int.ofNat_inj.mp hsum

/-- **THE LEAF'S LINE-42 PREMISE FAILS AT EVERY PRIME OF THE p = 151 WINDOW** -- all 31 of them, in the brief's
integers. sweep81's census map listed this branch as clean in Nat; the band machine here does it in the brief's words. -/
theorem premise42_fails_on_the_window {q : ℕ} (hq : q ∈ W) : ¬ Line42 47565 q := by
  obtain ⟨ h157, h331, hqp, hqpd34 ⟩ := mem_W hq
  have hqpd : ¬ (q ∣ 315 * 151) := fun hd => hqpd34 (by rw [b_eq]; exact hd)
  intro hA
  exact (line42_bridge q hqp hqpd (by omega)).mp hA (line42_throughout q hq)

/-- **THE WHOLE p = 151 BRANCH IS VACUOUS, IN THE BRIEF'S OWN LANGUAGE.** At every one of the 31 window primes the
leaf's line-42 premise is false, so its hypothesis set has no member at b = 47565 and its implication holds throughout
the branch for the cheapest of reasons. -/
theorem branch151_vacuous : ∀ q ∈ W, ¬ Line42 47565 q :=
  fun q hq => premise42_fails_on_the_window hq

end LaneVacua93

#print axioms LaneVacua93.branch151_vacuous
#print axioms LaneVacua93.premise42_fails_on_the_window
#print axioms LaneVacua93.line42_bridge
#print axioms LaneVacua93.Gl_47565
