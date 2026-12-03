-- # c21-87: THE p = 109 BRANCH, CLOSED IN THE LEAF'S OWN LANGUAGE
--
-- Leaf: Erdos470.erdos_470.variants.odd_weird_10_pow_21.R1.H1.R1.H1.R1.H2.R1.H2 (lefttosolve.com).
--
-- c21-84 and c21-85 closed the two branches of the 315 family that keep a premise, and c21-86 closed the tail and proved
-- the family finite. What was left in the brief's language was the CLEAN branches: sweep77 (p = 107), sweep78 (p = 113's
-- neighbours) and sweep79 (p = 109) each swept a window in which the leaf's line-42 premise fails everywhere, but in the
-- lane's Nat arithmetic. This round does p = 109 in the leaf's own words, and it is the biggest of the clean branches:
-- b = 34335 = 315 * 109, a window of 311 primes (110 <= q <= 2287), and sweep79 found NO exception. The definitions Pl,
-- Rl, Gl, El, Line42 are the brief's lines 39-42 verbatim; line42_bridge moves sweep79's census across, and
-- premise42_fails_on_the_window gives the leaf's line-42 premise FALSE at EVERY prime of the window; branch109_vacuous is
-- the branch verdict. Gl_34335 prices the leaf's G at 30 beside it.
-- Lane asset: sweep79.lean (the p = 109 sweep), restated here so this file is self-contained over Mathlib.
-- Tree credit: @AndrewRegnier, reduction artnoage (PR 97438).

import Mathlib

set_option maxHeartbeats 4000000

namespace LaneVacua87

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


theorem prime109 : Nat.Prime (109 : ℕ) := by decide
theorem b_eq : (34335 : ℕ) = 315 * 109 := by norm_num

/-- The divisor sum at b = 34335 (target74's number, by the same lift). -/
theorem SD_33705 : SD 34335 = 68640 := by
  rw [b_eq, SD_315p 109 prime109 (by norm_num : ¬ ((109 : ℕ) ∣ 315))]
  try norm_num

/-- The one ring step (c21-75). -/
theorem E_fact (p q : ℤ) : 624 + 624*p + 624*q - 6*p*q = 6 * (10920 - (p - 104) * (q - 104)) := by ring

/-- The abundance, factorised (c21-75). -/
theorem E_ab (p q : ℕ) (hp : p.Prime) (hpd : ¬ (p ∣ 315)) (hq : q.Prime)
    (hqpd : ¬ (q ∣ 315 * p)) :
    EOf (315 * p * q) = 6 * (10920 - ((p : ℤ) - 104) * ((q : ℤ) - 104)) := by
  rw [E_315pq p q hp hpd hq hqpd, E_fact]

/-- **The target at p = 109 is SD b minus 30 q** (c21-76). The identity every census run uses. -/
theorem E_109q (q : ℕ) (hq : q.Prime) (hqpd : ¬ (q ∣ 315 * 109)) :
    EOf (315 * 109 * q) = (68640 : ℤ) - 30 * (q : ℤ) := by
  rw [E_ab 109 q prime109 (by norm_num : ¬ ((109 : ℕ) ∣ 315)) hq hqpd]
  ring

/-- **The subset sums of the divisors of 315**, as a powerset image: 4096 subsets, so the description is honest and cheap. -/
def S : Finset ℕ := (315 : ℕ).divisors.powerset.image (fun s => s.sum id)

/-- **Nine holes, exactly.** The subset sums of 315's divisors cover [0, 624] except 2 (c21-73's missing value), the four
values just below 315 that need the divisor 315 itself, and the complements of those near 624. -/
theorem S_ex : Finset.Icc 0 624 \ S =
    {2, 307, 310, 311, 312, 313, 314, 317, 622} := by native_decide

/-- **Complement arithmetic** (c21-76). Remove divisors summing to 30 q and what is left sums to the target. -/
theorem div_sum_compl (q : ℕ) (C : Finset ℕ) (hC : C ⊆ (34335 : ℕ).divisors)
    (hc : C.sum id = 30 * q) : ((34335 : ℕ).divisors \ C).sum id = 68640 - 30 * q := by
  have hsplit : ((34335 : ℕ).divisors \ C).sum id + C.sum id = (34335 : ℕ).divisors.sum id :=
    Finset.sum_sdiff hC
  have hd : (34335 : ℕ).divisors.sum id = 68640 := SD_33705
  rw [hc, hd] at hsplit
  omega

/-- **Line 42, as a Prop.** The leaf's premise at the prime `q`: its target is NOT a sum of distinct divisors of `b`. -/
def P42 (q : ℕ) : Prop := ∃ s ⊆ (34335 : ℕ).divisors, s.sum id = (68640 - 30 * q : ℕ)

/-- **THE CENSUS MACHINE** (c21-76): 30 q a subset-sum of b's divisors implies the target IS a subset-sum, i.e. line 42 FALSE. -/
theorem line42_fails_of (q : ℕ) (C : Finset ℕ) (hC : C ⊆ (34335 : ℕ).divisors)
    (hc : C.sum id = 30 * q) :
    P42 q :=
  Exists.intro ((34335 : ℕ).divisors \ C) ⟨ Finset.sdiff_subset, div_sum_compl q C hC hc ⟩

/-- **THE WINDOW.** The primes the leaf's abundance premise admits at p = 109 (c21-75: 0 < E needs q <= 2287). -/
def W : Finset ℕ := (Finset.Icc 110 2287).filter (fun q => q.Prime ∧ ¬ (q ∣ 34335))

/-- Four hundred and ninety-four of them, certified. -/
theorem W_card : W.card = 311 := by native_decide


/-- **The low cover** (c21-78). Every value in [3, 306] is a sum of DISTINCT divisors of 315. Certified once. -/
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

/-- **Membership by size.** Below 109 the only hole is 2, and 2 is exactly the residue the bands shift away from. -/
theorem mem_S_small {n : ℕ} (h : n ≤ 108) (h2 : n ≠ 2) : n ∈ S := by
  by_cases h0 : n = 0
  · rw [h0]; exact zero_in_S
  · by_cases h1 : n = 1
    · rw [h1]; exact one_in_S
    · exact S_cover_low (Finset.mem_Icc.mpr ⟨ by omega, by omega ⟩)


/-- **Divisibility is enough** to be a divisor of 34335: the definition unfolds to a filter. -/
theorem mem_divs (y : ℕ) (h : y ∣ 34335) : y ∈ (34335 : ℕ).divisors := by
  have hpos : 0 < y := Nat.pos_of_dvd_of_pos h (by omega)
  show y ∈ (Finset.Icc 1 34335).filter (fun x => x ∣ 34335)
  exact Finset.mem_filter.mpr ⟨ Finset.mem_Icc.mpr ⟨ hpos, Nat.le_of_dvd (by omega) h ⟩, h ⟩

/-- Divisors of 315 are divisors of 34335 (109 * 315). -/
theorem divs315_sub : (315 : ℕ).divisors ⊆ (34335 : ℕ).divisors := by
  refine Finset.subset_iff.mpr (fun d hd => ?_)
  have hdle : d ∣ 315 := Nat.dvd_of_mem_divisors hd
  have h315 : (315 : ℕ) ∣ 34335 := ⟨ 109, by norm_num ⟩
  have h34 : d ∣ 34335 := Nat.dvd_trans hdle h315
  have hpos : 0 < d := Nat.pos_of_dvd_of_pos hdle (by omega)
  show d ∈ (Finset.Icc 1 34335).filter (fun x => x ∣ 34335)
  exact Finset.mem_filter.mpr ⟨ Finset.mem_Icc.mpr ⟨ hpos, Nat.le_of_dvd (by omega) h34 ⟩, h34 ⟩

/-- **109 times a divisor of 315 divides 34335.** -/
theorem div_mul109 (d : ℕ) (hd : d ∣ 315) : (109 * d) ∣ 34335 := by
  obtain ⟨ k, hk ⟩ := hd
  exact ⟨ k, by rw [show (34335 : ℕ) = 109 * 315 by ring, hk]; ring ⟩

/-- **The two halves of a split subset** sit inside the divisors of 34335. -/
theorem split_sub (A B : Finset ℕ) (hA : A ⊆ (315 : ℕ).divisors) (hB : B ⊆ (315 : ℕ).divisors) :
    (B.image (fun x => 109 * x)) ∪ A ⊆ (34335 : ℕ).divisors := by
  refine Finset.subset_iff.mpr (fun y hy => ?_)
  rcases Finset.mem_union.mp hy with hy | hy
  · obtain ⟨ d, hd, rfl ⟩ := (Finset.mem_image (s := B) (f := fun x => 109 * x)).mp hy
    exact mem_divs _ (div_mul109 d (Nat.dvd_of_mem_divisors (hB hd)))
  · exact mem_divs _ (Nat.dvd_trans (Nat.dvd_of_mem_divisors (hA hy)) ⟨ 109, by norm_num ⟩)

/-- **The halves are disjoint:** a multiple of 109 cannot divide 315, and every divisor of 315 does. -/
theorem disj315 (A B : Finset ℕ) (hA : A ⊆ (315 : ℕ).divisors) (hB : B ⊆ (315 : ℕ).divisors) :
    Disjoint (B.image (fun x => 109 * x)) A := by
  apply Finset.disjoint_left.mpr
  intro y hy1 hy2
  obtain ⟨ d, hd, hy ⟩ := (Finset.mem_image (s := B) (f := fun x => 109 * x)).mp hy1
  have hb : (109 : ℕ) ∣ y := ⟨ d, hy.symm ⟩
  have hd' : y ∣ 315 := Nat.dvd_of_mem_divisors (hA hy2)
  exact absurd (Nat.dvd_trans hb hd') (by norm_num : ¬ ((109 : ℕ) ∣ 315))

/-- **109 times a subset sum of 315's divisors.** -/
theorem sum_image_mul (B : Finset ℕ) : (B.image (fun x => 109 * x)).sum id = 109 * B.sum id := by
  rw [Finset.sum_image]
  · simp only [id_eq, Finset.mul_sum]
  · exact fun x _ y _ h => Nat.eq_of_mul_eq_mul_left (by decide : 0 < (109 : ℕ)) h

/-- **SPLIT FORM: the sum of a split subset.** -/
theorem split_sum (A B : Finset ℕ) (hA : A ⊆ (315 : ℕ).divisors) (hB : B ⊆ (315 : ℕ).divisors) :
    ((B.image (fun x => 109 * x)) ∪ A).sum id = 109 * B.sum id + A.sum id := by
  rw [Finset.sum_union (disj315 A B hA hB), sum_image_mul]

-- THE SPLIT-FORM BRIDGE (the step c21-77 named as the next lane proof): a + 109 b, a and b subset sums of 315's
-- divisors, makes 30 q a subset sum of 34335's divisors, hence makes the leaf's line-42 premise FALSE.
set_option maxRecDepth 12000 in theorem S_mem (n : ℕ) : n ∈ S <-> ∃ s ∈ (315 : ℕ).divisors.powerset, s.sum id = n := Finset.mem_image

theorem split_to_P42 {q a b : ℕ} (ha : a ∈ S) (hb : b ∈ S) (h : a + 109 * b = 30 * q) : P42 q := by
  obtain ⟨ A, hA, hAs ⟩ := (S_mem a).mp ha
  obtain ⟨ B, hB, hBs ⟩ := (S_mem b).mp hb
  have hA2 : A ⊆ (315 : ℕ).divisors := Finset.mem_powerset.mp hA
  have hB2 : B ⊆ (315 : ℕ).divisors := Finset.mem_powerset.mp hB
  refine line42_fails_of q ((B.image (fun x => 109 * x)) ∪ A) (split_sub A B hA2 hB2) ?_
  rw [split_sum A B hA2 hB2, hBs, hAs]
  omega

/-- **The window membership, destructured.** -/
theorem mem_W {q : ℕ} (hq : q ∈ W) : 110 ≤ q ∧ q ≤ 2287 ∧ q.Prime ∧ ¬ (q ∣ 34335) := by
  have hf := (Finset.mem_filter (s := Finset.Icc 110 2287)
    (p := fun q => q.Prime ∧ ¬ (q ∣ 34335))).mp hq
  have hi := Finset.mem_Icc.mp hf.1
  exact ⟨ hi.1, hi.2, hf.2.1, hf.2.2 ⟩

/-- **Membership in the top band's shape** (c21-79). The top band's a is always 24 mod 30 in [24 , 594] , and no hole of S is 24 mod 30 , so it lands in one of the two covers. -/
theorem mem_S_top {n : ℕ} (hlo : 24 ≤ n) (hhi : n ≤ 594) (hm : n % 30 = 24) : n ∈ S := by
  by_cases h : n ≤ 306
  · refine S_cover_low (Finset.mem_Icc.mpr ⟨ ?_ , h ⟩) <;> omega
  · refine S_cover_high (Finset.mem_Icc.mpr ⟨ ?_ , ?_ ⟩) <;> omega

/-- **BAND A: the 148 primes q ≤ 1060.** Symbolic: b = (30 q) / 109 and a = (30 q) % 109; the residue 2 (the one hole of S below 109) shifts a to 111 and b down by one. Both branches land in the low cover. -/
theorem bandA {q : ℕ} (hq : q ∈ W) (hup : q ≤ 1060) :
    ∃ a b , a ∈ S ∧ b ∈ S ∧ 30 * q = a + 109 * b := by
  have hW := mem_W hq
  have h110 := hW.1
  have h2287 := hW.2.1
  set r := (30 * q) % 109
  set f := (30 * q) / 109
  have hdiv : 109 * f + r = 30 * q := Nat.div_add_mod (30 * q) 109
  have hrle : r < 109 := Nat.mod_lt (30 * q) (by omega : 0 < (109 : ℕ))
  by_cases hr2 : r = 2
  · refine ⟨ 111 , f - 1 , S_cover_low (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , S_cover_low (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , ?_ ⟩
    rw [hr2] at hdiv
    omega
  · refine ⟨ r , f , mem_S_small (by omega) hr2 , S_cover_low (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , ?_ ⟩
    omega

/-- **BAND B: the 144 primes 1160 ≤ q ≤ 2259.** Same split with b in the high cover; the shift lands at f - 1 GE 318. -/
theorem bandB {q : ℕ} (hq : q ∈ W) (hlo : 1160 ≤ q) (hhi : q ≤ 2259) :
    ∃ a b , a ∈ S ∧ b ∈ S ∧ 30 * q = a + 109 * b := by
  have hW := mem_W hq
  have h110 := hW.1
  have h2287 := hW.2.1
  set r := (30 * q) % 109
  set f := (30 * q) / 109
  have hdiv : 109 * f + r = 30 * q := Nat.div_add_mod (30 * q) 109
  have hrle : r < 109 := Nat.mod_lt (30 * q) (by omega : 0 < (109 : ℕ))
  by_cases hr2 : r = 2
  · refine ⟨ 111 , f - 1 , S_cover_low (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , S_cover_high (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , ?_ ⟩
    rw [hr2] at hdiv
    omega
  · refine ⟨ r , f , mem_S_small (by omega) hr2 , S_cover_high (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , ?_ ⟩
    omega

/-- **BAND C: the last 4 primes (2269, 2273, 2281, 2287).** Here b = 624 = SD 315 and a = 30 q - 68016 is 24 mod 30 in [24 , 594] , which mem_S_top covers. -/
theorem bandC {q : ℕ} (hq : q ∈ W) (hlo : 2268 ≤ q) (hhi : q ≤ 2287) :
    ∃ a b , a ∈ S ∧ b ∈ S ∧ 30 * q = a + 109 * b := by
  refine ⟨ 30 * q - 68016 , 624 , mem_S_top (by omega) (by omega) (by omega) , in_S_624 , ?_ ⟩
  omega

/-- **The two gaps are prime-by-prime.** These certify the gaps are no wider than the named primes below. -/
theorem gap1 : ∀ q ∈ Finset.Icc 1061 1159 , q.Prime → q = 1061 ∨ q = 1063 ∨ q = 1069 ∨ q = 1087 ∨ q = 1091 ∨ q = 1093 ∨ q = 1097 ∨ q = 1103 ∨ q = 1109 ∨ q = 1117 ∨ q = 1123 ∨ q = 1129 ∨ q = 1151 ∨ q = 1153 := by native_decide
theorem gap2 : ∀ q ∈ Finset.Icc 2260 2267 , q.Prime → q = 2267 := by native_decide

theorem split_1061 : ∃ a b , a ∈ S ∧ b ∈ S ∧ 30 * 1061 = a + 109 * b :=
  ⟨ 547 , 287 , S_cover_high (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , S_cover_low (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , by norm_num ⟩
theorem split_1063 : ∃ a b , a ∈ S ∧ b ∈ S ∧ 30 * 1063 = a + 109 * b :=
  ⟨ 607 , 287 , S_cover_high (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , S_cover_low (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , by norm_num ⟩
theorem split_1069 : ∃ a b , a ∈ S ∧ b ∈ S ∧ 30 * 1069 = a + 109 * b :=
  ⟨ 569 , 289 , S_cover_high (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , S_cover_low (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , by norm_num ⟩
theorem split_1087 : ∃ a b , a ∈ S ∧ b ∈ S ∧ 30 * 1087 = a + 109 * b :=
  ⟨ 564 , 294 , S_cover_high (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , S_cover_low (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , by norm_num ⟩
theorem split_1091 : ∃ a b , a ∈ S ∧ b ∈ S ∧ 30 * 1091 = a + 109 * b :=
  ⟨ 575 , 295 , S_cover_high (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , S_cover_low (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , by norm_num ⟩
theorem split_1093 : ∃ a b , a ∈ S ∧ b ∈ S ∧ 30 * 1093 = a + 109 * b :=
  ⟨ 526 , 296 , S_cover_high (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , S_cover_low (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , by norm_num ⟩
theorem split_1097 : ∃ a b , a ∈ S ∧ b ∈ S ∧ 30 * 1097 = a + 109 * b :=
  ⟨ 537 , 297 , S_cover_high (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , S_cover_low (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , by norm_num ⟩
theorem split_1103 : ∃ a b , a ∈ S ∧ b ∈ S ∧ 30 * 1103 = a + 109 * b :=
  ⟨ 608 , 298 , S_cover_high (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , S_cover_low (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , by norm_num ⟩
theorem split_1109 : ∃ a b , a ∈ S ∧ b ∈ S ∧ 30 * 1109 = a + 109 * b :=
  ⟨ 570 , 300 , S_cover_high (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , S_cover_low (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , by norm_num ⟩
theorem split_1117 : ∃ a b , a ∈ S ∧ b ∈ S ∧ 30 * 1117 = a + 109 * b :=
  ⟨ 592 , 302 , S_cover_high (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , S_cover_low (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , by norm_num ⟩
theorem split_1123 : ∃ a b , a ∈ S ∧ b ∈ S ∧ 30 * 1123 = a + 109 * b :=
  ⟨ 554 , 304 , S_cover_high (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , S_cover_low (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , by norm_num ⟩
theorem split_1129 : ∃ a b , a ∈ S ∧ b ∈ S ∧ 30 * 1129 = a + 109 * b :=
  ⟨ 516 , 306 , S_cover_high (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , S_cover_low (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , by norm_num ⟩
theorem split_1151 : ∃ a b , a ∈ S ∧ b ∈ S ∧ 30 * 1151 = a + 109 * b :=
  ⟨ 195 , 315 , S_cover_low (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , in_S_315 , by norm_num ⟩
theorem split_1153 : ∃ a b , a ∈ S ∧ b ∈ S ∧ 30 * 1153 = a + 109 * b :=
  ⟨ 255 , 315 , S_cover_low (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , in_S_315 , by norm_num ⟩
theorem split_2267 : ∃ a b , a ∈ S ∧ b ∈ S ∧ 30 * 2267 = a + 109 * b :=
  ⟨ 539 , 619 , S_cover_high (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , S_cover_high (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , by norm_num ⟩

theorem split_c1061 {q : ℕ} (h : q = 1061) : ∃ a b , a ∈ S ∧ b ∈ S ∧ 30 * q = a + 109 * b := by
  rw [h]
  exact split_1061
theorem split_c1063 {q : ℕ} (h : q = 1063) : ∃ a b , a ∈ S ∧ b ∈ S ∧ 30 * q = a + 109 * b := by
  rw [h]
  exact split_1063
theorem split_c1069 {q : ℕ} (h : q = 1069) : ∃ a b , a ∈ S ∧ b ∈ S ∧ 30 * q = a + 109 * b := by
  rw [h]
  exact split_1069
theorem split_c1087 {q : ℕ} (h : q = 1087) : ∃ a b , a ∈ S ∧ b ∈ S ∧ 30 * q = a + 109 * b := by
  rw [h]
  exact split_1087
theorem split_c1091 {q : ℕ} (h : q = 1091) : ∃ a b , a ∈ S ∧ b ∈ S ∧ 30 * q = a + 109 * b := by
  rw [h]
  exact split_1091
theorem split_c1093 {q : ℕ} (h : q = 1093) : ∃ a b , a ∈ S ∧ b ∈ S ∧ 30 * q = a + 109 * b := by
  rw [h]
  exact split_1093
theorem split_c1097 {q : ℕ} (h : q = 1097) : ∃ a b , a ∈ S ∧ b ∈ S ∧ 30 * q = a + 109 * b := by
  rw [h]
  exact split_1097
theorem split_c1103 {q : ℕ} (h : q = 1103) : ∃ a b , a ∈ S ∧ b ∈ S ∧ 30 * q = a + 109 * b := by
  rw [h]
  exact split_1103
theorem split_c1109 {q : ℕ} (h : q = 1109) : ∃ a b , a ∈ S ∧ b ∈ S ∧ 30 * q = a + 109 * b := by
  rw [h]
  exact split_1109
theorem split_c1117 {q : ℕ} (h : q = 1117) : ∃ a b , a ∈ S ∧ b ∈ S ∧ 30 * q = a + 109 * b := by
  rw [h]
  exact split_1117
theorem split_c1123 {q : ℕ} (h : q = 1123) : ∃ a b , a ∈ S ∧ b ∈ S ∧ 30 * q = a + 109 * b := by
  rw [h]
  exact split_1123
theorem split_c1129 {q : ℕ} (h : q = 1129) : ∃ a b , a ∈ S ∧ b ∈ S ∧ 30 * q = a + 109 * b := by
  rw [h]
  exact split_1129
theorem split_c1151 {q : ℕ} (h : q = 1151) : ∃ a b , a ∈ S ∧ b ∈ S ∧ 30 * q = a + 109 * b := by
  rw [h]
  exact split_1151
theorem split_c1153 {q : ℕ} (h : q = 1153) : ∃ a b , a ∈ S ∧ b ∈ S ∧ 30 * q = a + 109 * b := by
  rw [h]
  exact split_1153
theorem split_c2267 {q : ℕ} (h : q = 2267) : ∃ a b , a ∈ S ∧ b ∈ S ∧ 30 * q = a + 109 * b := by
  rw [h]
  exact split_2267

/-- **THE SWEEP OF THE SPLIT.** Every prime the leaf's abundance premise admits at p = 109 has 30 q = a + 109 b with a and b subset sums of 315's divisors: three symbolic bands plus 15 named primes , no case left out. -/
theorem split_of_window {q : ℕ} (hq : q ∈ W) :
    ∃ a b , a ∈ S ∧ b ∈ S ∧ 30 * q = a + 109 * b := by
  have hW := mem_W hq
  have h110 := hW.1
  have h2287 := hW.2.1
  have hp := hW.2.2.1
  by_cases hA : q ≤ 1060
  · exact bandA hq hA
  · by_cases hB : q ≤ 1159
    · have hcase := gap1 q (Finset.mem_Icc.mpr ⟨ by omega , hB ⟩) hp
      by_cases h1 : q = 1061
      · exact split_c1061 h1
      · by_cases h2 : q = 1063
        · exact split_c1063 h2
        · by_cases h3 : q = 1069
          · exact split_c1069 h3
          · by_cases h4 : q = 1087
            · exact split_c1087 h4
            · by_cases h5 : q = 1091
              · exact split_c1091 h5
              · by_cases h6 : q = 1093
                · exact split_c1093 h6
                · by_cases h7 : q = 1097
                  · exact split_c1097 h7
                  · by_cases h8 : q = 1103
                    · exact split_c1103 h8
                    · by_cases h9 : q = 1109
                      · exact split_c1109 h9
                      · by_cases h10 : q = 1117
                        · exact split_c1117 h10
                        · by_cases h11 : q = 1123
                          · exact split_c1123 h11
                          · by_cases h12 : q = 1129
                            · exact split_c1129 h12
                            · by_cases h13 : q = 1151
                              · exact split_c1151 h13
                              · by_cases h14 : q = 1153
                                · exact split_c1153 h14
                                · exfalso
                                  omega
    · by_cases hC : q ≤ 2259
      · exact bandB hq (by omega) hC
      · by_cases hD : q ≤ 2267
        · have hcase := gap2 q (Finset.mem_Icc.mpr ⟨ by omega , hD ⟩) hp
          by_cases g1 : q = 2267
          · exact split_c2267 g1
          · exfalso
            omega
        · exact bandC hq (by omega) h2287

/-- **THE 311-PRIME SWEEP: the leaf's line-42 premise is FALSE at every prime of the window at p = 109.** -/
theorem line42_throughout (q : ℕ) (hq : q ∈ W) : P42 q := by
  obtain ⟨ a , b , ha , hb , h ⟩ := split_of_window hq
  exact split_to_P42 ha hb h.symm

/-- The premise itself , negated: the second branch of the 315 family has nothing to work with anywhere in its own abundance window. -/
theorem leaf42_false_throughout (q : ℕ) (hq : q ∈ W) : ¬ (¬ (P42 q)) :=
  fun h => h (line42_throughout q hq)

/-- **The partition is certified:** 148 + 14 + 144 + 1 + 4 = 311 , so the bands and gaps are the whole window. -/
theorem partA : (W.filter (fun q => q ≤ 1060)).card = 148 := by native_decide
theorem partG1 : (W.filter (fun q => 1061 ≤ q ∧ q ≤ 1159)).card = 14 := by native_decide
theorem partB : (W.filter (fun q => 1160 ≤ q ∧ q ≤ 2259)).card = 144 := by native_decide
theorem partG2 : (W.filter (fun q => 2260 ≤ q ∧ q ≤ 2267)).card = 1 := by native_decide
theorem partC : (W.filter (fun q => 2268 ≤ q)).card = 4 := by native_decide
theorem part_sum : 148 + 14 + 144 + 1 + 4 = 311 := by omega
-- ============================================================================
-- THE LEAF'S BRIEF, LINES 38-42, VERBATIM, AT b = 34335 (the p = 109 branch)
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

/-- The proper-divisor sum of 34335, computed: 34305. -/
theorem Psum_34335 : ∑ d ∈ (34335 : ℕ).properDivisors, d = 34305 := by native_decide

/-- **The Z reading of the proper-divisor sum** (cover82's PZ_cast, the shape that keeps numerals out of the kernel's
recursion path). -/
theorem PZ_cast (n : ℕ) : (∑ d ∈ n.properDivisors, (d : ℤ)) = ((∑ d ∈ n.properDivisors, d : ℕ) : ℤ) := by
  rw [Nat.cast_sum]

/-- **The leaf's P at b = 34335 is 34305.** -/
theorem Pl_34335 : Pl 34335 = (34305 : ℤ) := by
  show (∑ d ∈ (34335 : ℕ).properDivisors, (d : ℤ)) = _
  rw [PZ_cast]
  exact_mod_cast Psum_34335

/-- **The leaf's G at b = 34335 is 30** (the gcd of 68640 and 68670). -/
theorem Gl_34335 : Gl 34335 = (30 : ℤ) := by
  show (Nat.gcd (sigma 1 34335) (2 * 34335) : ℤ) = _
  exact_mod_cast (by native_decide : Nat.gcd (sigma 1 34335) (2 * 34335) = 30)

/-- **The leaf's target E at b = 34335**, from the branch's closed form. -/
theorem El_109 (q : ℕ) (hq : q.Prime) (hqpd : ¬ (q ∣ 315 * 109)) :
    El 34335 q = (68640 : ℤ) - 30 * (q : ℤ) := by
  show EOf (34335 * q) = _
  rw [show (34335 : ℕ) * q = 315 * 109 * q from by rw [b_eq], E_109q q hq hqpd]

/-- **THE BRIDGE.** The brief's line-42 premise at b = 34335 IS the arithmetic statement sweep79's census runs, so the
sweep's kernel-checked Nat results say what the brief says. -/
theorem line42_bridge (q : ℕ) (hq : q.Prime) (hqpd : ¬ (q ∣ 315 * 109)) (hbound : 30 * q ≤ 68640) :
    Line42 34335 q ↔ ¬ ∃ s ⊆ (34335 : ℕ).divisors, s.sum id = 68640 - 30 * q := by
  have hE : El 34335 q = (68640 : ℤ) - 30 * (q : ℤ) := El_109 q hq hqpd
  have hcast : ((68640 - 30 * q : ℕ) : ℤ) = (68640 : ℤ) - 30 * (q : ℤ) := Nat.cast_sub hbound
  constructor
  · intro h ⟨ s, hs, hsum ⟩
    exact h ⟨ s, hs, by
      rw [hE, ← Nat.cast_sum]
      rw [show (∑ d ∈ s, d) = 68640 - 30 * q from hsum]
      exact hcast ⟩
  · intro h ⟨ s, hs, hsum ⟩
    refine h ⟨ s, hs, ?_ ⟩
    rw [← Nat.cast_sum, hE] at hsum
    rw [← hcast] at hsum
    exact Int.ofNat_inj.mp hsum

/-- **THE LEAF'S LINE-42 PREMISE FAILS AT EVERY PRIME OF THE p = 109 WINDOW** -- all 311 of them, in the brief's
integers. sweep79 found no exception on this branch, and the bridge turns that into the brief's own statement. -/
theorem premise42_fails_on_the_window {q : ℕ} (hq : q ∈ W) : ¬ Line42 34335 q := by
  obtain ⟨ h110, h2287, hqp, hqpd34 ⟩ := mem_W hq
  have hqpd : ¬ (q ∣ 315 * 109) := fun hd => hqpd34 (by rw [b_eq]; exact hd)
  intro hA
  exact (line42_bridge q hqp hqpd (by omega)).mp hA (line42_throughout q hq)

/-- **THE WHOLE p = 109 BRANCH IS VACUOUS, IN THE BRIEF'S OWN LANGUAGE.** At every one of the 311 window primes the
leaf's line-42 premise is false, so its hypothesis set has no member at b = 34335 and its implication holds throughout
the branch for the cheapest of reasons. -/
theorem branch109_vacuous : ∀ q ∈ W, ¬ Line42 34335 q :=
  fun q hq => premise42_fails_on_the_window hq

end LaneVacua87

#print axioms LaneVacua87.branch109_vacuous
#print axioms LaneVacua87.premise42_fails_on_the_window
#print axioms LaneVacua87.line42_bridge
#print axioms LaneVacua87.Gl_34335
