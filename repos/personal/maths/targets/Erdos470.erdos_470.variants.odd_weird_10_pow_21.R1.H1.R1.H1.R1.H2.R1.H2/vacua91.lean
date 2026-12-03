-- # c21-91: THE p = 137 BRANCH, CLOSED IN THE LEAF'S OWN LANGUAGE, AND THE TOP BAND IS ALIVE HERE
--
-- Leaf: Erdos470.erdos_470.variants.odd_weird_10_pow_21.R1.H1.R1.H1.R1.H2.R1.H2 (lefttosolve.com).
--
-- c21-84 to c21-90 closed the two surviving branches, the tail, and p = 107, 109, 113, 127, 131 of the 315 family in the
-- brief's own words. This round takes the next clean branch off sweep81's census map: b = 43155 = 315 * 137, the tightest
-- window in the family -- 51 primes (139 <= q <= 433). The target is E = 86112 - 198 q (El_137), the proper divisors of b
-- sum to 42957 (Pl_43155), and the leaf's G at this b is 18 (Gl_43155, the gcd of 86112 and 86310) while the census
-- machine consumes the target's own coefficient 198 = 6p - 624, which is 11 times it.
-- THE ROUND'S STRUCTURAL FACT, WHICH c21-90 ASKED FOR: AT THIS p THE TOP BAND IS NOT EMPTY. Its b is 624 = SD 315 and its
-- a = 198 q - 85488 with 85488 = 137 * 624, and 198 * 433 = 85734 clears it (top_band_reaches), so bandC is a real band
-- over the last prime -- and its a = 246 lies in the LOW cover, not the high cover where p = 127's top band sat. A band
-- over b = 624 is a shape that must be computed per branch, never assumed in either direction.
-- The rest is c21-88's band machine, retargeted: f = (198 q) / 137 and r = (198 q) % 137, and f lands in the low
-- cover of S (all of [3 , 306]) for the 14 primes q <= 211 and in the high cover ([318 , 621]) for the 35 primes
-- 221 <= q <= 430, with the residue 2, the only hole of S below 137, shifted to a = 139 and b down by one. The FIRST GAP
-- IS EMPTY OF PRIMES here (gap1: [212 , 220] holds none), which is why the bands sit adjacent; the second gap holds 431,
-- where f = 622 is the one hole of S above 318, and 431 splits as 261 + 137 * 621. part_sum certifies
-- 14 + 0 + 35 + 1 + 1 = 51 is the whole window.
-- Pl, Rl, Gl, El, Line42 are brief lines 39-42 verbatim; line42_bridge carries the census across the cast,
-- premise42_fails_on_the_window gives the leaf's line-42 premise FALSE at EVERY prime of the window, and
-- branch137_vacuous is the branch verdict.
-- Lane assets: sweep77.lean (the generic 315 machinery) and vacua90.lean (the covers, the split bridge, the window
-- lemma), restated here so this file is self-contained over Mathlib.
-- Tree credit: @AndrewRegnier, reduction artnoage (PR 97438).

import Mathlib

set_option maxHeartbeats 4000000

namespace LaneVacua91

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
theorem prime137 : Nat.Prime (137 : ℕ) := by decide
theorem b_eq : (43155 : ℕ) = 315 * 137 := by norm_num

/-- The divisor sum at b = 43155 (the same lift as sweep77's SD_315). -/
theorem SD_43155 : SD 43155 = 86112 := by
  rw [b_eq, SD_315p 137 prime137 (by norm_num : ¬ ((137 : ℕ) ∣ 315))]
  try norm_num

/-- The one ring step (c21-75). -/
theorem E_fact (p q : ℤ) : 624 + 624*p + 624*q - 6*p*q = 6 * (10920 - (p - 104) * (q - 104)) := by ring

/-- The abundance, factorised (c21-75). -/
theorem E_ab (p q : ℕ) (hp : p.Prime) (hpd : ¬ (p ∣ 315)) (hq : q.Prime)
    (hqpd : ¬ (q ∣ 315 * p)) :
    EOf (315 * p * q) = 6 * (10920 - ((p : ℤ) - 104) * ((q : ℤ) - 104)) := by
  rw [E_315pq p q hp hpd hq hqpd, E_fact]

/-- **The target at p = 137 is SD b minus 198 q.** The identity every census run uses. -/
theorem E_137q (q : ℕ) (hq : q.Prime) (hqpd : ¬ (q ∣ 315 * 137)) :
    EOf (315 * 137 * q) = (86112 : ℤ) - 198 * (q : ℤ) := by
  rw [E_ab 137 q prime137 (by norm_num : ¬ ((137 : ℕ) ∣ 315)) hq hqpd]
  ring

/-- **The subset sums of the divisors of 315**, as a powerset image: 4096 subsets, so the description is honest and cheap. -/
def S : Finset ℕ := (315 : ℕ).divisors.powerset.image (fun s => s.sum id)

/-- **Nine holes, exactly.** The subset sums of 315's divisors cover [0, 624] except 2, the values just below 315 that
need the divisor 315 itself, and the complements of those near 624. -/
theorem S_ex : Finset.Icc 0 624 \ S =
    {2, 307, 310, 311, 312, 313, 314, 317, 622} := by native_decide

/-- **Complement arithmetic** (c21-76). Remove divisors summing to 198 q and what is left sums to the target. -/
theorem div_sum_compl (q : ℕ) (C : Finset ℕ) (hC : C ⊆ (43155 : ℕ).divisors)
    (hc : C.sum id = 198 * q) : ((43155 : ℕ).divisors \ C).sum id = 86112 - 198 * q := by
  have hsplit : ((43155 : ℕ).divisors \ C).sum id + C.sum id = (43155 : ℕ).divisors.sum id :=
    Finset.sum_sdiff hC
  have hd : (43155 : ℕ).divisors.sum id = 86112 := SD_43155
  rw [hc, hd] at hsplit
  omega

/-- **Line 42, as a Prop.** The leaf's premise at the prime q: its target is NOT a sum of distinct divisors of b. -/
def P42 (q : ℕ) : Prop := ∃ s ⊆ (43155 : ℕ).divisors, s.sum id = (86112 - 198 * q : ℕ)

/-- **THE CENSUS MACHINE** (c21-76): 198 q a subset-sum of b's divisors implies the target IS a subset-sum, i.e. line 42 FALSE. -/
theorem line42_fails_of (q : ℕ) (C : Finset ℕ) (hC : C ⊆ (43155 : ℕ).divisors)
    (hc : C.sum id = 198 * q) :
    P42 q :=
  Exists.intro ((43155 : ℕ).divisors \ C) ⟨ Finset.sdiff_subset, div_sum_compl q C hC hc ⟩

/-- **THE WINDOW.** The primes the leaf's abundance premise admits at p = 137 (0 < E needs 198 q < 86112, i.e. q <= 434). -/
def W : Finset ℕ := (Finset.Icc 139 433).filter (fun q => q.Prime ∧ ¬ (q ∣ 43155))

/-- Fifty-one of them, certified: the tightest window in the family so far. -/
theorem W_card : W.card = 51 := by native_decide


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

/-- **Membership by size.** Below 137 the only hole is 2, and 2 is exactly the residue the bands shift away from. -/
theorem mem_S_small {n : ℕ} (h : n ≤ 108) (h2 : n ≠ 2) : n ∈ S := by
  by_cases h0 : n = 0
  · rw [h0]; exact zero_in_S
  · by_cases h1 : n = 1
    · rw [h1]; exact one_in_S
    · exact S_cover_low (Finset.mem_Icc.mpr ⟨ by omega, by omega ⟩)


/-- **Divisibility is enough** to be a divisor of 43155: the definition unfolds to a filter. -/
theorem mem_divs (y : ℕ) (h : y ∣ 43155) : y ∈ (43155 : ℕ).divisors := by
  have hpos : 0 < y := Nat.pos_of_dvd_of_pos h (by omega)
  show y ∈ (Finset.Icc 1 43155).filter (fun x => x ∣ 43155)
  exact Finset.mem_filter.mpr ⟨ Finset.mem_Icc.mpr ⟨ hpos, Nat.le_of_dvd (by omega) h ⟩, h ⟩

/-- Divisors of 315 are divisors of 43155 (137 * 315). -/
theorem divs315_sub : (315 : ℕ).divisors ⊆ (43155 : ℕ).divisors := by
  refine Finset.subset_iff.mpr (fun d hd => ?_)
  have hdle : d ∣ 315 := Nat.dvd_of_mem_divisors hd
  have h315 : (315 : ℕ) ∣ 43155 := ⟨ 137, by norm_num ⟩
  have h34 : d ∣ 43155 := Nat.dvd_trans hdle h315
  have hpos : 0 < d := Nat.pos_of_dvd_of_pos hdle (by omega)
  show d ∈ (Finset.Icc 1 43155).filter (fun x => x ∣ 43155)
  exact Finset.mem_filter.mpr ⟨ Finset.mem_Icc.mpr ⟨ hpos, Nat.le_of_dvd (by omega) h34 ⟩, h34 ⟩

/-- **137 times a divisor of 315 divides 43155.** -/
theorem div_mul137 (d : ℕ) (hd : d ∣ 315) : (137 * d) ∣ 43155 := by
  obtain ⟨ k, hk ⟩ := hd
  exact ⟨ k, by rw [show (43155 : ℕ) = 137 * 315 by ring, hk]; ring ⟩

/-- **The two halves of a split subset** sit inside the divisors of 43155. -/
theorem split_sub (A B : Finset ℕ) (hA : A ⊆ (315 : ℕ).divisors) (hB : B ⊆ (315 : ℕ).divisors) :
    (B.image (fun x => 137 * x)) ∪ A ⊆ (43155 : ℕ).divisors := by
  refine Finset.subset_iff.mpr (fun y hy => ?_)
  rcases Finset.mem_union.mp hy with hy | hy
  · obtain ⟨ d, hd, rfl ⟩ := (Finset.mem_image (s := B) (f := fun x => 137 * x)).mp hy
    exact mem_divs _ (div_mul137 d (Nat.dvd_of_mem_divisors (hB hd)))
  · exact mem_divs _ (Nat.dvd_trans (Nat.dvd_of_mem_divisors (hA hy)) ⟨ 137, by norm_num ⟩)

/-- **The halves are disjoint:** a multiple of 137 cannot divide 315, and every divisor of 315 does. -/
theorem disj315 (A B : Finset ℕ) (hA : A ⊆ (315 : ℕ).divisors) (hB : B ⊆ (315 : ℕ).divisors) :
    Disjoint (B.image (fun x => 137 * x)) A := by
  apply Finset.disjoint_left.mpr
  intro y hy1 hy2
  obtain ⟨ d, hd, hy ⟩ := (Finset.mem_image (s := B) (f := fun x => 137 * x)).mp hy1
  have hb : (137 : ℕ) ∣ y := ⟨ d, hy.symm ⟩
  have hd' : y ∣ 315 := Nat.dvd_of_mem_divisors (hA hy2)
  exact absurd (Nat.dvd_trans hb hd') (by norm_num : ¬ ((137 : ℕ) ∣ 315))

/-- **137 times a subset sum of 315's divisors.** -/
theorem sum_image_mul (B : Finset ℕ) : (B.image (fun x => 137 * x)).sum id = 137 * B.sum id := by
  rw [Finset.sum_image]
  · simp only [id_eq, Finset.mul_sum]
  · exact fun x _ y _ h => Nat.eq_of_mul_eq_mul_left (by decide : 0 < (137 : ℕ)) h

/-- **SPLIT FORM: the sum of a split subset.** -/
theorem split_sum (A B : Finset ℕ) (hA : A ⊆ (315 : ℕ).divisors) (hB : B ⊆ (315 : ℕ).divisors) :
    ((B.image (fun x => 137 * x)) ∪ A).sum id = 137 * B.sum id + A.sum id := by
  rw [Finset.sum_union (disj315 A B hA hB), sum_image_mul]


-- divisors, makes 198 q a subset sum of 43155's divisors, hence makes the leaf's line-42 premise FALSE.
set_option maxRecDepth 12000 in theorem S_mem (n : ℕ) : n ∈ S <-> ∃ s ∈ (315 : ℕ).divisors.powerset, s.sum id = n := Finset.mem_image

theorem split_to_P42 {q a b : ℕ} (ha : a ∈ S) (hb : b ∈ S) (h : a + 137 * b = 198 * q) : P42 q := by
  obtain ⟨ A, hA, hAs ⟩ := (S_mem a).mp ha
  obtain ⟨ B, hB, hBs ⟩ := (S_mem b).mp hb
  have hA2 : A ⊆ (315 : ℕ).divisors := Finset.mem_powerset.mp hA
  have hB2 : B ⊆ (315 : ℕ).divisors := Finset.mem_powerset.mp hB
  refine line42_fails_of q ((B.image (fun x => 137 * x)) ∪ A) (split_sub A B hA2 hB2) ?_
  rw [split_sum A B hA2 hB2, hBs, hAs]
  omega


theorem mem_W {q : ℕ} (hq : q ∈ W) : 139 ≤ q ∧ q ≤ 433 ∧ q.Prime ∧ ¬ (q ∣ 43155) := by
  set_option maxRecDepth 12000 in
  have hf := (Finset.mem_filter (s := Finset.Icc 139 433)
    (p := fun q => q.Prime ∧ ¬ (q ∣ 43155))).mp hq
  have hi := Finset.mem_Icc.mp hf.1
  exact ⟨ hi.1, hi.2, hf.2.1, hf.2.2 ⟩

/-- **Membership below 137.** The only hole of S below 137 is 2, and 2 is exactly the residue the bands shift away from. -/
theorem mem_S_137 {n : ℕ} (h : n ≤ 136) (h2 : n ≠ 2) : n ∈ S := by
  by_cases h0 : n = 0
  · rw [h0]; exact zero_in_S
  · by_cases h1 : n = 1
    · rw [h1]; exact one_in_S
    · exact S_cover_low (Finset.mem_Icc.mpr ⟨ by omega, by omega ⟩)

/-- **BAND A: the 14 primes q <= 211.** Symbolic: b = (198 q) / 137 and a = (198 q) % 137; the residue 2 (the one hole
of S below 137) shifts a to 139 and b down by one. Both branches land in the low cover [3 , 306]. -/
theorem bandA {q : ℕ} (hq : q ∈ W) (hup : q ≤ 211) :
    ∃ a b , a ∈ S ∧ b ∈ S ∧ 198 * q = a + 137 * b := by
  have hW := mem_W hq
  have h139 := hW.1
  have h433 := hW.2.1
  set r := (198 * q) % 137
  set f := (198 * q) / 137
  have hdiv : 137 * f + r = 198 * q := Nat.div_add_mod (198 * q) 137
  have hrle : r < 137 := Nat.mod_lt (198 * q) (by omega : 0 < (137 : ℕ))
  by_cases hr2 : r = 2
  · refine ⟨ 139 , f - 1 , S_cover_low (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , S_cover_low (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , ?_ ⟩
    rw [hr2] at hdiv
    omega
  · refine ⟨ r , f , mem_S_137 (by omega) hr2 , S_cover_low (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , ?_ ⟩
    omega

/-- **BAND B: the 35 primes 221 <= q <= 430.** The same split with b in the high cover; the shift lands at f - 1 >= 318. -/
theorem bandB {q : ℕ} (hq : q ∈ W) (hlo : 221 ≤ q) (hhi : q ≤ 430) :
    ∃ a b , a ∈ S ∧ b ∈ S ∧ 198 * q = a + 137 * b := by
  have hW := mem_W hq
  set r := (198 * q) % 137
  set f := (198 * q) / 137
  have hdiv : 137 * f + r = 198 * q := Nat.div_add_mod (198 * q) 137
  have hrle : r < 137 := Nat.mod_lt (198 * q) (by omega : 0 < (137 : ℕ))
  by_cases hr2 : r = 2
  · refine ⟨ 139 , f - 1 , S_cover_low (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , S_cover_high (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , ?_ ⟩
    rw [hr2] at hdiv
    omega
  · refine ⟨ r , f , mem_S_137 (by omega) hr2 , S_cover_high (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , ?_ ⟩
    omega

/-- **THE TOP BAND IS ALIVE AT THIS p**, and that is the fact this round exists to pin down. c21-90 found it empty at
p = 131; here its b is 624 = SD 315 and its a = 198 q - 85488 with 85488 = 137 * 624, and 198 * 433 = 85734 is above
85488, so a = 246 -- a member of the LOW cover, not the high one where p = 127 put its top band. -/
theorem top_band_reaches : (85488 : ℕ) < 198 * 433 := by norm_num
theorem bandC {q : ℕ} (hq : q ∈ W) (hlo : 433 ≤ q) (hhi : q ≤ 433) :
    ∃ a b , a ∈ S ∧ b ∈ S ∧ 198 * q = a + 137 * b := by
  refine ⟨ 198 * q - 85488 , 624 , S_cover_low (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , in_S_624 , ?_ ⟩
  omega

/-- **The first gap is EMPTY of primes**, which is why the two bands are adjacent here: no split is needed between
211 and 221. The second gap holds one prime, 431, where f = (198 * 431) / 137 = 622 lands on the one hole of S above
318, so 431 takes a split of its own: 261 + 137 * 621 = 85338 = 198 * 431, low cover and high cover. -/
theorem gap1 : ∀ q ∈ Finset.Icc 212 220 , ¬ q.Prime := by native_decide
theorem gap2 : ∀ q ∈ Finset.Icc 431 432 , q.Prime → q = 431 := by native_decide

theorem split_431 : ∃ a b , a ∈ S ∧ b ∈ S ∧ 198 * 431 = a + 137 * b :=
  ⟨ 261 , 621 , S_cover_low (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , S_cover_high (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , by norm_num ⟩

theorem split_c431 {q : ℕ} (h : q = 431) : ∃ a b , a ∈ S ∧ b ∈ S ∧ 198 * q = a + 137 * b := by
  rw [h]
  exact split_431

/-- **EVERY WINDOW PRIME SPLITS.** Two bands, an empty gap, one gap prime, and the top band. -/
theorem split_of_window {q : ℕ} (hq : q ∈ W) :
    ∃ a b , a ∈ S ∧ b ∈ S ∧ 198 * q = a + 137 * b := by
  have hW := mem_W hq
  have h139 := hW.1
  have h433 := hW.2.1
  have hp := hW.2.2.1
  by_cases hA : q ≤ 211
  · exact bandA hq hA
  · by_cases hG1 : q ≤ 220
    · exfalso
      exact (gap1 q (Finset.mem_Icc.mpr ⟨ by omega , hG1 ⟩)) hp
    · by_cases hB : q ≤ 430
      · exact bandB hq (by omega) hB
      · by_cases hG2 : q ≤ 432
        · have he := gap2 q (Finset.mem_Icc.mpr ⟨ by omega , hG2 ⟩) hp
          exact split_c431 he
        · exact bandC hq (by omega) (by omega)

/-- **THE 51-PRIME SWEEP: the leaf's line-42 premise is FALSE at every prime of the window at p = 137.** -/
theorem line42_throughout (q : ℕ) (hq : q ∈ W) : P42 q := by
  obtain ⟨ a , b , ha , hb , h ⟩ := split_of_window hq
  exact split_to_P42 ha hb h.symm

/-- The premise itself, negated: the b = 43155 branch has nothing to work with anywhere in its own abundance window. -/
theorem leaf42_false_throughout (q : ℕ) (hq : q ∈ W) : ¬ (¬ (P42 q)) :=
  fun h => h (line42_throughout q hq)

/-- **The partition is certified:** 14 + 0 + 35 + 1 + 1 = 51, so the bands and gaps are the whole window. The empty
part is not padding: it is the reason no split is needed between the two bands. -/
theorem partA : (W.filter (fun q => q ≤ 211)).card = 14 := by native_decide
theorem partG1 : (W.filter (fun q => 212 ≤ q ∧ q ≤ 220)).card = 0 := by native_decide
theorem partB : (W.filter (fun q => 221 ≤ q ∧ q ≤ 430)).card = 35 := by native_decide
theorem partG2 : (W.filter (fun q => 431 ≤ q ∧ q ≤ 432)).card = 1 := by native_decide
theorem partC : (W.filter (fun q => 433 ≤ q)).card = 1 := by native_decide
theorem part_sum : 14 + 0 + 35 + 1 + 1 = 51 := by omega

-- ============================================================================
-- THE LEAF'S BRIEF, LINES 39-42, VERBATIM, AT b = 43155 (the p = 137 branch)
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

/-- The proper-divisor sum of 43155, computed: 42957. -/
theorem Psum_43155 : ∑ d ∈ (43155 : ℕ).properDivisors, d = 42957 := by native_decide

/-- **The Z reading of the proper-divisor sum** (cover82's PZ_cast, the shape that keeps numerals out of the kernel's
recursion path; c21-87 lost a cycle to that trap). -/
theorem PZ_cast (n : ℕ) : (∑ d ∈ n.properDivisors, (d : ℤ)) = ((∑ d ∈ n.properDivisors, d : ℕ) : ℤ) := by
  rw [Nat.cast_sum]

/-- **The leaf's P at b = 43155 is 42957.** -/
theorem Pl_43155 : Pl 43155 = (42957 : ℤ) := by
  show (∑ d ∈ (43155 : ℕ).properDivisors, (d : ℤ)) = _
  rw [PZ_cast]
  exact_mod_cast Psum_43155

/-- **The leaf's G at b = 43155 is 18** (the gcd of 86112 and 86310). The target's coefficient, 198, is 11 times it. -/
theorem Gl_43155 : Gl 43155 = (18 : ℤ) := by
  show (Nat.gcd (sigma 1 43155) (2 * 43155) : ℤ) = _
  exact_mod_cast (by native_decide : Nat.gcd (sigma 1 43155) (2 * 43155) = 18)

/-- **The leaf's target E at b = 43155**, from the branch's closed form. -/
theorem El_137 (q : ℕ) (hq : q.Prime) (hqpd : ¬ (q ∣ 315 * 137)) :
    El 43155 q = (86112 : ℤ) - 198 * (q : ℤ) := by
  show EOf (43155 * q) = _
  rw [show (43155 : ℕ) * q = 315 * 137 * q from by rw [b_eq], E_137q q hq hqpd]

/-- **THE BRIDGE.** The brief's line-42 premise at b = 43155 IS the arithmetic statement the census runs, so the
kernel-checked Nat results say what the brief says. -/
theorem line42_bridge (q : ℕ) (hq : q.Prime) (hqpd : ¬ (q ∣ 315 * 137)) (hbound : 198 * q ≤ 86112) :
    Line42 43155 q ↔ ¬ ∃ s ⊆ (43155 : ℕ).divisors, s.sum id = 86112 - 198 * q := by
  have hE : El 43155 q = (86112 : ℤ) - 198 * (q : ℤ) := El_137 q hq hqpd
  have hcast : ((86112 - 198 * q : ℕ) : ℤ) = (86112 : ℤ) - 198 * (q : ℤ) := Nat.cast_sub hbound
  constructor
  · intro h ⟨ s, hs, hsum ⟩
    exact h ⟨ s, hs, by
      rw [hE, ← Nat.cast_sum]
      rw [show (∑ d ∈ s, d) = 86112 - 198 * q from hsum]
      exact hcast ⟩
  · intro h ⟨ s, hs, hsum ⟩
    refine h ⟨ s, hs, ?_ ⟩
    rw [← Nat.cast_sum, hE] at hsum
    rw [← hcast] at hsum
    exact Int.ofNat_inj.mp hsum

/-- **THE LEAF'S LINE-42 PREMISE FAILS AT EVERY PRIME OF THE p = 137 WINDOW** -- all 51 of them, in the brief's
integers. sweep81's census map listed this branch as clean in Nat; the band machine here does it in the brief's words. -/
theorem premise42_fails_on_the_window {q : ℕ} (hq : q ∈ W) : ¬ Line42 43155 q := by
  obtain ⟨ h139, h433, hqp, hqpd34 ⟩ := mem_W hq
  have hqpd : ¬ (q ∣ 315 * 137) := fun hd => hqpd34 (by rw [b_eq]; exact hd)
  intro hA
  exact (line42_bridge q hqp hqpd (by omega)).mp hA (line42_throughout q hq)

/-- **THE WHOLE p = 137 BRANCH IS VACUOUS, IN THE BRIEF'S OWN LANGUAGE.** At every one of the 51 window primes the
leaf's line-42 premise is false, so its hypothesis set has no member at b = 43155 and its implication holds throughout
the branch for the cheapest of reasons. -/
theorem branch137_vacuous : ∀ q ∈ W, ¬ Line42 43155 q :=
  fun q hq => premise42_fails_on_the_window hq

end LaneVacua91

#print axioms LaneVacua91.branch137_vacuous
#print axioms LaneVacua91.premise42_fails_on_the_window
#print axioms LaneVacua91.line42_bridge
#print axioms LaneVacua91.Gl_43155
