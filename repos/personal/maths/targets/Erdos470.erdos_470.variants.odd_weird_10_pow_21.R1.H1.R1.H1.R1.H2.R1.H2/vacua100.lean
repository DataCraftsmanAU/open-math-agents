-- # c21-100: THE p = 191 BRANCH, THE TOP BAND ALIVE, EXACTLY WHERE c21-99 SAID THE MARGIN WAS GOING
--
-- Leaf: Erdos470.erdos_470.variants.odd_weird_10_pow_21.R1.H1.R1.H1.R1.H2.R1.H2 (lefttosolve.com).
--
-- c21-84 to c21-99 closed the two surviving branches, the tail, the finiteness bound, and p = 107, 109, 113, 127,
-- 131, 137, 139, 151, 157, 163, 167, 173, 179, 181 of the 315 family in the brief's own words. This round takes the
-- branch that c21-99's margin predicted: b = 60165 = 315 * 191, window 7 primes (193 <= q <= 229), the tightest in
-- the family. The target is E = 119808 - 522 q (El_191), the proper divisors of b sum to 59643 (Pl_60165), and the
-- leaf's G at this b is 18 (Gl_60165, the gcd of 119808 and 120330) against the target's coefficient 522 = 6p - 624,
-- which is 29 times it (coef_div_Gl).
-- THE TOP BAND IS ALIVE, the third branch in the family where it is. c21-99 measured the margin
-- coef * q_max - 624 p at -1602 for p = 181; here it is +354, since 522 * 229 = 119538 exceeds 624 * 191 = 119184
-- (top_band_live). The live margins in the family are +378 at 127, +498 at 167 and +354 here: the sign is what a
-- branch has to test, never the size of its neighbour's. The window's top prime 229 therefore has quotient f = 625, above the high cover's ceiling 621,
-- and remainder a = 522 * 229 - 624 * 191 = 354, which lies in the high cover (top_a_in_S) and splits on the member
-- the cover block names by hand, in_S_624: 354 + 191 * 624 = 119538 = 522 * 229 (split_229). The interval [228 , 228]
-- under it holds no prime (gap_top), and the high cover carries the other six, where f runs from 527 to 620
-- (bandB_total), so the census is a band plus a top with an empty gap: 0 + 6 + 0 + 1 = 7 (part_sum).
-- The low band stays empty, as c21-94 proved it must for every p at least 156: the coefficient 522 is above
-- 2p = 382 (coef_gt_2p), so the quotient clears the low cover's ceiling 306 at every window prime
-- (low_cover_ceiling, bandA_empty). The shifted case is dead here: r = 522 q mod 191 is 140q mod 191, so r = 2 asks
-- for q = 161 mod 191, and 161 = 7 * 23 while 352 is even (shift_instances).
-- Pl, Rl, Gl, El, Line42 are brief lines 39-42 verbatim; line42_bridge carries the census across the cast,
-- premise42_fails_on_the_window gives the leaf's line-42 premise FALSE at EVERY prime of the window, and
-- branch191_vacuous is the branch verdict.
-- Lane assets: sweep77.lean (the generic 315 machinery) and vacua99.lean (the covers, the split bridge, the window
-- lemma, and the named members in_S_308 / in_S_309 / in_S_315 / in_S_316 / in_S_624), restated here so this file is
-- self-contained over Mathlib. The splice anchors are found by pattern, as in c21-95 to c21-99.
-- Tree credit: @AndrewRegnier, reduction artnoage (PR 97438).

import Mathlib

set_option maxHeartbeats 4000000

namespace LaneVacua100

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
theorem prime191 : Nat.Prime (191 : ℕ) := by norm_num
theorem b_eq : (60165 : ℕ) = 315 * 191 := by norm_num

/-- The divisor sum at b = 60165 (the same lift as sweep77's SD_315). -/
theorem SD_60165 : SD 60165 = 119808 := by
  rw [b_eq, SD_315p 191 prime191 (by norm_num : ¬ ((191 : ℕ) ∣ 315))]
  try norm_num

/-- The one ring step (c21-75). -/
theorem E_fact (p q : ℤ) : 624 + 624*p + 624*q - 6*p*q = 6 * (10920 - (p - 104) * (q - 104)) := by ring

/-- The abundance, factorised (c21-75). -/
theorem E_ab (p q : ℕ) (hp : p.Prime) (hpd : ¬ (p ∣ 315)) (hq : q.Prime)
    (hqpd : ¬ (q ∣ 315 * p)) :
    EOf (315 * p * q) = 6 * (10920 - ((p : ℤ) - 104) * ((q : ℤ) - 104)) := by
  rw [E_315pq p q hp hpd hq hqpd, E_fact]

/-- **The target at p = 191 is SD b minus 522 q.** The identity every census run uses. -/
theorem E_191q (q : ℕ) (hq : q.Prime) (hqpd : ¬ (q ∣ 315 * 191)) :
    EOf (315 * 191 * q) = (119808 : ℤ) - 522 * (q : ℤ) := by
  rw [E_ab 191 q prime191 (by norm_num : ¬ ((191 : ℕ) ∣ 315)) hq hqpd]
  ring

/-- **The subset sums of the divisors of 315**, as a powerset image: 4096 subsets, so the description is honest and cheap. -/
def S : Finset ℕ := (315 : ℕ).divisors.powerset.image (fun s => s.sum id)

/-- **Nine holes, exactly.** The subset sums of 315's divisors cover [0, 624] except 2, the values just below 315 that
need the divisor 315 itself, and the complements of those near 624. -/
theorem S_ex : Finset.Icc 0 624 \ S =
    {2, 307, 310, 311, 312, 313, 314, 317, 622} := by native_decide

/-- **Complement arithmetic** (c21-76). Remove divisors summing to 522 q and what is left sums to the target. -/
theorem div_sum_compl (q : ℕ) (C : Finset ℕ) (hC : C ⊆ (60165 : ℕ).divisors)
    (hc : C.sum id = 522 * q) : ((60165 : ℕ).divisors \ C).sum id = 119808 - 522 * q := by
  have hsplit : ((60165 : ℕ).divisors \ C).sum id + C.sum id = (60165 : ℕ).divisors.sum id :=
    Finset.sum_sdiff hC
  have hd : (60165 : ℕ).divisors.sum id = 119808 := SD_60165
  rw [hc, hd] at hsplit
  omega

/-- **Line 42, as a Prop.** The leaf's premise at the prime q: its target is NOT a sum of distinct divisors of b. -/
def P42 (q : ℕ) : Prop := ∃ s ⊆ (60165 : ℕ).divisors, s.sum id = (119808 - 522 * q : ℕ)

/-- **THE CENSUS MACHINE** (c21-76): 522 q a subset-sum of b's divisors implies the target IS a subset-sum, i.e. line 42 FALSE. -/
theorem line42_fails_of (q : ℕ) (C : Finset ℕ) (hC : C ⊆ (60165 : ℕ).divisors)
    (hc : C.sum id = 522 * q) :
    P42 q :=
  Exists.intro ((60165 : ℕ).divisors \ C) ⟨ Finset.sdiff_subset, div_sum_compl q C hC hc ⟩

/-- **THE WINDOW.** The primes the leaf's abundance premise admits at p = 191 (0 < E needs 522 q < 119808, i.e. q <= 229). -/
def W : Finset ℕ := (Finset.Icc 193 229).filter (fun q => q.Prime ∧ ¬ (q ∣ 60165))

/-- 7 of them, certified: the window keeps shrinking as p grows. -/
theorem W_card : W.card = 7 := by native_decide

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

/-- **Membership by size.** Below 191 the only hole is 2, and 2 is exactly the residue the bands shift away from. -/
theorem mem_S_small {n : ℕ} (h : n ≤ 108) (h2 : n ≠ 2) : n ∈ S := by
  by_cases h0 : n = 0
  · rw [h0]; exact zero_in_S
  · by_cases h1 : n = 1
    · rw [h1]; exact one_in_S
    · exact S_cover_low (Finset.mem_Icc.mpr ⟨ by omega, by omega ⟩)


/-- **Divisibility is enough** to be a divisor of 60165: the definition unfolds to a filter. -/
theorem mem_divs (y : ℕ) (h : y ∣ 60165) : y ∈ (60165 : ℕ).divisors := by
  have hpos : 0 < y := Nat.pos_of_dvd_of_pos h (by omega)
  show y ∈ (Finset.Icc 1 60165).filter (fun x => x ∣ 60165)
  exact Finset.mem_filter.mpr ⟨ Finset.mem_Icc.mpr ⟨ hpos, Nat.le_of_dvd (by omega) h ⟩, h ⟩

/-- Divisors of 315 are divisors of 60165 (191 * 315). -/
theorem divs315_sub : (315 : ℕ).divisors ⊆ (60165 : ℕ).divisors := by
  refine Finset.subset_iff.mpr (fun d hd => ?_)
  have hdle : d ∣ 315 := Nat.dvd_of_mem_divisors hd
  have h315 : (315 : ℕ) ∣ 60165 := ⟨ 191, by norm_num ⟩
  have h34 : d ∣ 60165 := Nat.dvd_trans hdle h315
  have hpos : 0 < d := Nat.pos_of_dvd_of_pos hdle (by omega)
  show d ∈ (Finset.Icc 1 60165).filter (fun x => x ∣ 60165)
  exact Finset.mem_filter.mpr ⟨ Finset.mem_Icc.mpr ⟨ hpos, Nat.le_of_dvd (by omega) h34 ⟩, h34 ⟩

/-- **191 times a divisor of 315 divides 60165.** -/
theorem div_mul191 (d : ℕ) (hd : d ∣ 315) : (191 * d) ∣ 60165 := by
  obtain ⟨ k, hk ⟩ := hd
  exact ⟨ k, by rw [show (60165 : ℕ) = 191 * 315 by ring, hk]; ring ⟩

/-- **The two halves of a split subset** sit inside the divisors of 60165. -/
theorem split_sub (A B : Finset ℕ) (hA : A ⊆ (315 : ℕ).divisors) (hB : B ⊆ (315 : ℕ).divisors) :
    (B.image (fun x => 191 * x)) ∪ A ⊆ (60165 : ℕ).divisors := by
  refine Finset.subset_iff.mpr (fun y hy => ?_)
  rcases Finset.mem_union.mp hy with hy | hy
  · obtain ⟨ d, hd, rfl ⟩ := (Finset.mem_image (s := B) (f := fun x => 191 * x)).mp hy
    exact mem_divs _ (div_mul191 d (Nat.dvd_of_mem_divisors (hB hd)))
  · exact mem_divs _ (Nat.dvd_trans (Nat.dvd_of_mem_divisors (hA hy)) ⟨ 191, by norm_num ⟩)

/-- **The halves are disjoint:** a multiple of 191 cannot divide 315, and every divisor of 315 does. -/
theorem disj315 (A B : Finset ℕ) (hA : A ⊆ (315 : ℕ).divisors) (hB : B ⊆ (315 : ℕ).divisors) :
    Disjoint (B.image (fun x => 191 * x)) A := by
  apply Finset.disjoint_left.mpr
  intro y hy1 hy2
  obtain ⟨ d, hd, hy ⟩ := (Finset.mem_image (s := B) (f := fun x => 191 * x)).mp hy1
  have hb : (191 : ℕ) ∣ y := ⟨ d, hy.symm ⟩
  have hd' : y ∣ 315 := Nat.dvd_of_mem_divisors (hA hy2)
  exact absurd (Nat.dvd_trans hb hd') (by norm_num : ¬ ((191 : ℕ) ∣ 315))

/-- **191 times a subset sum of 315's divisors.** -/
theorem sum_image_mul (B : Finset ℕ) : (B.image (fun x => 191 * x)).sum id = 191 * B.sum id := by
  rw [Finset.sum_image]
  · simp only [id_eq, Finset.mul_sum]
  · exact fun x _ y _ h => Nat.eq_of_mul_eq_mul_left (by decide : 0 < (191 : ℕ)) h

/-- **SPLIT FORM: the sum of a split subset.** -/
theorem split_sum (A B : Finset ℕ) (hA : A ⊆ (315 : ℕ).divisors) (hB : B ⊆ (315 : ℕ).divisors) :
    ((B.image (fun x => 191 * x)) ∪ A).sum id = 191 * B.sum id + A.sum id := by
  rw [Finset.sum_union (disj315 A B hA hB), sum_image_mul]

set_option maxRecDepth 12000 in theorem S_mem (n : ℕ) : n ∈ S <-> ∃ s ∈ (315 : ℕ).divisors.powerset, s.sum id = n := Finset.mem_image

theorem split_to_P42 {q a b : ℕ} (ha : a ∈ S) (hb : b ∈ S) (h : a + 191 * b = 522 * q) : P42 q := by
  obtain ⟨ A, hA, hAs ⟩ := (S_mem a).mp ha
  obtain ⟨ B, hB, hBs ⟩ := (S_mem b).mp hb
  have hA2 : A ⊆ (315 : ℕ).divisors := Finset.mem_powerset.mp hA
  have hB2 : B ⊆ (315 : ℕ).divisors := Finset.mem_powerset.mp hB
  refine line42_fails_of q ((B.image (fun x => 191 * x)) ∪ A) (split_sub A B hA2 hB2) ?_
  rw [split_sum A B hA2 hB2, hBs, hAs]
  omega

theorem mem_W {q : ℕ} (hq : q ∈ W) : 193 ≤ q ∧ q ≤ 229 ∧ q.Prime ∧ ¬ (q ∣ 60165) := by
  set_option maxRecDepth 12000 in
  have hf := (Finset.mem_filter (s := Finset.Icc 193 229)
    (p := fun q => q.Prime ∧ ¬ (q ∣ 60165))).mp hq
  have hi := Finset.mem_Icc.mp hf.1
  exact ⟨ hi.1, hi.2, hf.2.1, hf.2.2 ⟩

/-- **Membership below 191.** The only hole of S below 191 is 2, and 2 is exactly the residue the band shifts away from. -/
theorem mem_S_191 {n : ℕ} (h : n ≤ 190) (h2 : n ≠ 2) : n ∈ S := by
  by_cases h0 : n = 0
  · rw [h0]; exact zero_in_S
  · by_cases h1 : n = 1
    · rw [h1]; exact one_in_S
    · exact S_cover_low (Finset.mem_Icc.mpr ⟨ by omega, by omega ⟩)

/-- **THE TOP BAND IS ALIVE HERE**, and that is the shape c21-91 pinned down (full at 127 in the high cover,
empty at 131, full at 137 in the LOW cover, empty at 139, 151, 157, 163): 522 * 229 = 119538 exceeds
624 * 191 = 119184, so over b = 624 = SD 315 the remainder is a = 354, which is in the high cover of S. -/
theorem top_band_live : (522 * 229 : ℕ) > 119184 := by norm_num
theorem top_a_in_S : (354 : ℕ) ∈ S := S_cover_high (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩)

/-- **The top prime splits on b = 624**, the member the cover block names by hand. -/
theorem split_229 : ∃ a b , a ∈ S ∧ b ∈ S ∧ 522 * 229 = a + 191 * b :=
  ⟨ 354 , 624 , top_a_in_S , in_S_624 , by norm_num ⟩
theorem split_c229 {q : ℕ} (h : q = 229) : ∃ a b , a ∈ S ∧ b ∈ S ∧ 522 * q = a + 191 * b := by
  rw [h]
  exact split_229

/-- **The gap between the band and the top prime holds no prime**: [228 , 228]. -/
theorem gap_top : ∀ q ∈ Finset.Icc 228 228 , ¬ q.Prime := by native_decide

/-- **WHY THE LOW BAND IS EMPTY HERE** (c21-94's family fact). coef = 6p - 624 is above 2p for p >= 156; at
p = 191 that is 522 against 382 (coef_gt_2p), so for q >= p + 1 the quotient f = (522 q) / 191 clears 306, the
ceiling of the LOW cover (low_cover_ceiling), and bandA_empty certifies it over the window. -/
theorem coef_gt_2p : (2 : ℕ) * 191 < 522 := by norm_num
theorem low_cover_ceiling {q f : ℕ} (hf : f = (522 * q) / 191) (hlo : 193 ≤ q) : 306 < f := by omega
theorem bandA_empty : (W.filter (fun q => (522 * q) / 191 ≤ 306)).card = 0 := by native_decide

/-- **The high cover carries every window prime up to 227**: f runs from 527 to 620 over them, which is why the
band lemma closes at that prime and the top prime is handed to b = 624 above. -/
theorem bandB_total : ∀ q ∈ W.filter (fun q => q ≤ 227) , 318 ≤ (522 * q) / 191 ∧ (522 * q) / 191 ≤ 621 := by native_decide

/-- **THE BAND: every window prime below the top splits.** The residue 2 is shifted to a = 193 with b down by
one, and f - 1 stays inside the high cover. -/
theorem bandB {q : ℕ} (hq : q ∈ W) (hhi : q ≤ 227) :
    ∃ a b , a ∈ S ∧ b ∈ S ∧ 522 * q = a + 191 * b := by
  have hW := mem_W hq
  set r := (522 * q) % 191
  set f := (522 * q) / 191
  have hdiv : 191 * f + r = 522 * q := Nat.div_add_mod (522 * q) 191
  have hrle : r < 191 := Nat.mod_lt (522 * q) (by omega : 0 < (191 : ℕ))
  by_cases hr2 : r = 2
  · refine ⟨ 193 , f - 1 , S_cover_low (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , S_cover_high (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , ?_ ⟩
    rw [hr2] at hdiv
    omega
  · refine ⟨ r , f , mem_S_191 (by omega) hr2 , S_cover_high (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , ?_ ⟩
    omega

/-- **Window primes in the shifted case** (residue 2): 0. r = 140 q mod 191, so r = 2 asks for q = 161 mod 191. -/
theorem shift_instances : (W.filter (fun q => (522 * q) % 191 = 2)).card = 0 := by native_decide

/-- **EVERY WINDOW PRIME SPLITS**: the band below 227, the top prime 229 on b = 624, and no prime in between. -/
theorem split_of_window {q : ℕ} (hq : q ∈ W) :
    ∃ a b , a ∈ S ∧ b ∈ S ∧ 522 * q = a + 191 * b := by
  have hW := mem_W hq
  by_cases hqT : q = 229
  · exact split_c229 hqT
  · by_cases hg : q ≤ 227
    · exact bandB hq hg
    · exfalso
      exact absurd hW.2.2.1 (gap_top q (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩))

/-- **THE 7-PRIME SWEEP: the leaf's line-42 premise is FALSE at every prime of the window at p = 191.** -/
theorem line42_throughout (q : ℕ) (hq : q ∈ W) : P42 q := by
  obtain ⟨ a , b , ha , hb , h ⟩ := split_of_window hq
  exact split_to_P42 ha hb h.symm

/-- The premise itself, negated: the b = 60165 branch has nothing to work with anywhere in its own abundance window. -/
theorem leaf42_false_throughout (q : ℕ) (hq : q ∈ W) : ¬ (¬ (P42 q)) :=
  fun h => h (line42_throughout q hq)

/-- **The partition is certified:** 0 + 6 + 0 + 1 = 7 -- low band empty (c21-94's fact), the high band to 227,
an empty gap, and the top prime on b = 624. -/
theorem partA : (W.filter (fun q => (522 * q) / 191 ≤ 306)).card = 0 := by native_decide
theorem partB : (W.filter (fun q => q ≤ 227)).card = 6 := by native_decide
theorem partG : (W.filter (fun q => 228 ≤ q ∧ q ≤ 228)).card = 0 := by native_decide
theorem partT : (W.filter (fun q => q = 229)).card = 1 := by native_decide
theorem part_sum : 0 + 6 + 0 + 1 = 7 := by omega

-- ============================================================================
-- THE LEAF'S BRIEF, LINES 39-42, VERBATIM, AT b = 60165 (the p = 191 branch)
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

/-- The proper-divisor sum of 60165, computed: 59643. -/
theorem Psum_60165 : ∑ d ∈ (60165 : ℕ).properDivisors, d = 59643 := by native_decide

/-- **The Z reading of the proper-divisor sum** (cover82's PZ_cast, the shape that keeps numerals out of the kernel's
recursion path; c21-87 lost a cycle to that trap). -/
theorem PZ_cast (n : ℕ) : (∑ d ∈ n.properDivisors, (d : ℤ)) = ((∑ d ∈ n.properDivisors, d : ℕ) : ℤ) := by
  rw [Nat.cast_sum]

/-- **The leaf's P at b = 60165 is 59643.** -/
theorem Pl_60165 : Pl 60165 = (59643 : ℤ) := by
  show (∑ d ∈ (60165 : ℕ).properDivisors, (d : ℤ)) = _
  rw [PZ_cast]
  exact_mod_cast Psum_60165

/-- **The leaf's G at b = 60165 is 18** (the gcd of 119808 and 120330), against the target's coefficient 522 = 6p - 624,
which is 29 times it (coef_div_Gl). The pair coincides only at p = 107, 109, 139, 149. -/
theorem Gl_60165 : Gl 60165 = (18 : ℤ) := by
  show (Nat.gcd (sigma 1 60165) (2 * 60165) : ℤ) = _
  exact_mod_cast (by native_decide : Nat.gcd (sigma 1 60165) (2 * 60165) = 18)
theorem coef_div_Gl : (522 : ℤ) = 29 * Gl 60165 := by
  rw [Gl_60165]
  norm_num

/-- **The leaf's target E at b = 60165**, from the branch's closed form. -/
theorem El_191 (q : ℕ) (hq : q.Prime) (hqpd : ¬ (q ∣ 315 * 191)) :
    El 60165 q = (119808 : ℤ) - 522 * (q : ℤ) := by
  show EOf (60165 * q) = _
  rw [show (60165 : ℕ) * q = 315 * 191 * q from by rw [b_eq], E_191q q hq hqpd]

/-- **THE BRIDGE.** The brief's line-42 premise at b = 60165 IS the arithmetic statement the census runs, so the
kernel-checked Nat results say what the brief says. -/
theorem line42_bridge (q : ℕ) (hq : q.Prime) (hqpd : ¬ (q ∣ 315 * 191)) (hbound : 522 * q ≤ 119808) :
    Line42 60165 q ↔ ¬ ∃ s ⊆ (60165 : ℕ).divisors, s.sum id = 119808 - 522 * q := by
  have hE : El 60165 q = (119808 : ℤ) - 522 * (q : ℤ) := El_191 q hq hqpd
  have hcast : ((119808 - 522 * q : ℕ) : ℤ) = (119808 : ℤ) - 522 * (q : ℤ) := Nat.cast_sub hbound
  constructor
  · intro h ⟨ s, hs, hsum ⟩
    exact h ⟨ s, hs, by
      rw [hE, ← Nat.cast_sum]
      rw [show (∑ d ∈ s, d) = 119808 - 522 * q from hsum]
      exact hcast ⟩
  · intro h ⟨ s, hs, hsum ⟩
    refine h ⟨ s, hs, ?_ ⟩
    rw [← Nat.cast_sum, hE] at hsum
    rw [← hcast] at hsum
    exact Int.ofNat_inj.mp hsum

/-- **THE LEAF'S LINE-42 PREMISE FAILS AT EVERY PRIME OF THE p = 191 WINDOW** -- all 7 of them, in the brief's
integers. sweep81's census map listed this branch as clean in Nat; the band machine here does it in the brief's words. -/
theorem premise42_fails_on_the_window {q : ℕ} (hq : q ∈ W) : ¬ Line42 60165 q := by
  obtain ⟨ hlo, hhi, hqp, hqpd34 ⟩ := mem_W hq
  have hqpd : ¬ (q ∣ 315 * 191) := fun hd => hqpd34 (by rw [b_eq]; exact hd)
  intro hA
  exact (line42_bridge q hqp hqpd (by omega)).mp hA (line42_throughout q hq)

/-- **THE WHOLE p = 191 BRANCH IS VACUOUS, IN THE BRIEF'S OWN LANGUAGE.** At every one of the 7 window primes the
leaf's line-42 premise is false, so its hypothesis set has no member at b = 60165 and its implication holds throughout
the branch for the cheapest of reasons. -/
theorem branch191_vacuous : ∀ q ∈ W, ¬ Line42 60165 q :=
  fun q hq => premise42_fails_on_the_window hq

end LaneVacua100

#print axioms LaneVacua100.branch191_vacuous
#print axioms LaneVacua100.premise42_fails_on_the_window
#print axioms LaneVacua100.line42_bridge
#print axioms LaneVacua100.Gl_60165
