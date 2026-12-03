-- # c21-88: THE p = 107 BRANCH, CLOSED IN THE LEAF'S OWN LANGUAGE, OVER THE WIDEST WINDOW IN THE FAMILY
--
-- Leaf: Erdos470.erdos_470.variants.odd_weird_10_pow_21.R1.H1.R1.H1.R1.H2.R1.H2 (lefttosolve.com).
--
-- c21-84 to c21-87 closed the two surviving branches, the tail and the p = 109 branch of the 315 family in the brief's
-- own words. sweep77 swept p = 107 by hand at 14 primes of its window and left the census in Nat arithmetic. This round
-- does the whole window, in the leaf's language, and the window here is the widest in the family: b = 33705 = 315 * 107,
-- the leaf's G is 18, its target is E = 67392 - 18 q, and 0 < E admits 494 primes (105 <= q <= 3743) -- 494, not the 311
-- at p = 109 or the 33 at p = 149. The new machine is the band split: b = (18 q) / 107 and a = (18 q) % 107 put a + 107 b
-- = 18 q in the low cover of S for the first 253 primes and in the high cover for the next 226, the residue 2 (the one
-- hole of S below 107) is shifted to a = 109 with b down by one, the last 3 primes ride on b = 624 = SD 315, and the 12
-- primes in the two transition gaps are certified one by one. Pl, Rl, Gl, El, Line42 are brief lines 39-42 verbatim;
-- line42_bridge carries the census across the cast, premise42_fails_on_the_window gives the leaf's line-42 premise FALSE
-- at EVERY prime of the window, and branch107_vacuous is the branch verdict.
-- Lane assets: sweep77.lean (the p = 107 sweep) and vacua87.lean (the cover machinery over 315), restated here so this
-- file is self-contained over Mathlib.
-- Tree credit: @AndrewRegnier, reduction artnoage (PR 97438).

import Mathlib

set_option maxHeartbeats 4000000

namespace LaneVacua88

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

/-- **Membership by size.** Below 107 the only hole is 2, and 2 is exactly the residue the bands shift away from. -/
theorem mem_S_small {n : ℕ} (h : n ≤ 108) (h2 : n ≠ 2) : n ∈ S := by
  by_cases h0 : n = 0
  · rw [h0]; exact zero_in_S
  · by_cases h1 : n = 1
    · rw [h1]; exact one_in_S
    · exact S_cover_low (Finset.mem_Icc.mpr ⟨ by omega, by omega ⟩)


/-- **Divisibility is enough** to be a divisor of 33705: the definition unfolds to a filter. -/
theorem mem_divs (y : ℕ) (h : y ∣ 33705) : y ∈ (33705 : ℕ).divisors := by
  have hpos : 0 < y := Nat.pos_of_dvd_of_pos h (by omega)
  show y ∈ (Finset.Icc 1 33705).filter (fun x => x ∣ 33705)
  exact Finset.mem_filter.mpr ⟨ Finset.mem_Icc.mpr ⟨ hpos, Nat.le_of_dvd (by omega) h ⟩, h ⟩

/-- Divisors of 315 are divisors of 33705 (107 * 315). -/
theorem divs315_sub : (315 : ℕ).divisors ⊆ (33705 : ℕ).divisors := by
  refine Finset.subset_iff.mpr (fun d hd => ?_)
  have hdle : d ∣ 315 := Nat.dvd_of_mem_divisors hd
  have h315 : (315 : ℕ) ∣ 33705 := ⟨ 107, by norm_num ⟩
  have h34 : d ∣ 33705 := Nat.dvd_trans hdle h315
  have hpos : 0 < d := Nat.pos_of_dvd_of_pos hdle (by omega)
  show d ∈ (Finset.Icc 1 33705).filter (fun x => x ∣ 33705)
  exact Finset.mem_filter.mpr ⟨ Finset.mem_Icc.mpr ⟨ hpos, Nat.le_of_dvd (by omega) h34 ⟩, h34 ⟩

/-- **107 times a divisor of 315 divides 33705.** -/
theorem div_mul107 (d : ℕ) (hd : d ∣ 315) : (107 * d) ∣ 33705 := by
  obtain ⟨ k, hk ⟩ := hd
  exact ⟨ k, by rw [show (33705 : ℕ) = 107 * 315 by ring, hk]; ring ⟩

/-- **The two halves of a split subset** sit inside the divisors of 33705. -/
theorem split_sub (A B : Finset ℕ) (hA : A ⊆ (315 : ℕ).divisors) (hB : B ⊆ (315 : ℕ).divisors) :
    (B.image (fun x => 107 * x)) ∪ A ⊆ (33705 : ℕ).divisors := by
  refine Finset.subset_iff.mpr (fun y hy => ?_)
  rcases Finset.mem_union.mp hy with hy | hy
  · obtain ⟨ d, hd, rfl ⟩ := (Finset.mem_image (s := B) (f := fun x => 107 * x)).mp hy
    exact mem_divs _ (div_mul107 d (Nat.dvd_of_mem_divisors (hB hd)))
  · exact mem_divs _ (Nat.dvd_trans (Nat.dvd_of_mem_divisors (hA hy)) ⟨ 107, by norm_num ⟩)

/-- **The halves are disjoint:** a multiple of 107 cannot divide 315, and every divisor of 315 does. -/
theorem disj315 (A B : Finset ℕ) (hA : A ⊆ (315 : ℕ).divisors) (hB : B ⊆ (315 : ℕ).divisors) :
    Disjoint (B.image (fun x => 107 * x)) A := by
  apply Finset.disjoint_left.mpr
  intro y hy1 hy2
  obtain ⟨ d, hd, hy ⟩ := (Finset.mem_image (s := B) (f := fun x => 107 * x)).mp hy1
  have hb : (107 : ℕ) ∣ y := ⟨ d, hy.symm ⟩
  have hd' : y ∣ 315 := Nat.dvd_of_mem_divisors (hA hy2)
  exact absurd (Nat.dvd_trans hb hd') (by norm_num : ¬ ((107 : ℕ) ∣ 315))

/-- **107 times a subset sum of 315's divisors.** -/
theorem sum_image_mul (B : Finset ℕ) : (B.image (fun x => 107 * x)).sum id = 107 * B.sum id := by
  rw [Finset.sum_image]
  · simp only [id_eq, Finset.mul_sum]
  · exact fun x _ y _ h => Nat.eq_of_mul_eq_mul_left (by decide : 0 < (107 : ℕ)) h

/-- **SPLIT FORM: the sum of a split subset.** -/
theorem split_sum (A B : Finset ℕ) (hA : A ⊆ (315 : ℕ).divisors) (hB : B ⊆ (315 : ℕ).divisors) :
    ((B.image (fun x => 107 * x)) ∪ A).sum id = 107 * B.sum id + A.sum id := by
  rw [Finset.sum_union (disj315 A B hA hB), sum_image_mul]


-- THE SPLIT-FORM BRIDGE (the step c21-77 named as the next lane proof): a + 107 b, a and b subset sums of 315's
-- divisors, makes 18 q a subset sum of 33705's divisors, hence makes the leaf's line-42 premise FALSE.
set_option maxRecDepth 12000 in theorem S_mem (n : ℕ) : n ∈ S <-> ∃ s ∈ (315 : ℕ).divisors.powerset, s.sum id = n := Finset.mem_image

theorem split_to_P42 {q a b : ℕ} (ha : a ∈ S) (hb : b ∈ S) (h : a + 107 * b = 18 * q) : P42 q := by
  obtain ⟨ A, hA, hAs ⟩ := (S_mem a).mp ha
  obtain ⟨ B, hB, hBs ⟩ := (S_mem b).mp hb
  have hA2 : A ⊆ (315 : ℕ).divisors := Finset.mem_powerset.mp hA
  have hB2 : B ⊆ (315 : ℕ).divisors := Finset.mem_powerset.mp hB
  refine line42_fails_of q ((B.image (fun x => 107 * x)) ∪ A) (split_sub A B hA2 hB2) ?_
  rw [split_sum A B hA2 hB2, hBs, hAs]
  omega

/-- **The window membership, destructured.** -/
theorem mem_W {q : ℕ} (hq : q ∈ W) : 105 ≤ q ∧ q ≤ 3743 ∧ q.Prime ∧ ¬ (q ∣ 33705) := by
  have hf := (Finset.mem_filter (s := Finset.Icc 105 3743)
    (p := fun q => q.Prime ∧ ¬ (q ∣ 33705))).mp hq
  have hi := Finset.mem_Icc.mp hf.1
  exact ⟨ hi.1, hi.2, hf.2.1, hf.2.2 ⟩

/-- **BAND A: the 253 primes q ≤ 1824.** Symbolic: b = (18 q) / 107 and a = (18 q) % 107; the residue 2 (the one
hole of S below 107) shifts a to 109 and b down by one. Both branches land in the low cover. -/
theorem bandA {q : ℕ} (hq : q ∈ W) (hup : q ≤ 1824) :
    ∃ a b , a ∈ S ∧ b ∈ S ∧ 18 * q = a + 107 * b := by
  have hW := mem_W hq
  have h105 := hW.1
  have h3743 := hW.2.1
  set r := (18 * q) % 107
  set f := (18 * q) / 107
  have hdiv : 107 * f + r = 18 * q := Nat.div_add_mod (18 * q) 107
  have hrle : r < 107 := Nat.mod_lt (18 * q) (by omega : 0 < (107 : ℕ))
  by_cases hr2 : r = 2
  · refine ⟨ 109 , f - 1 , S_cover_low (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , S_cover_low (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , ?_ ⟩
    rw [hr2] at hdiv
    omega
  · refine ⟨ r , f , mem_S_small (by omega) hr2 , S_cover_low (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , ?_ ⟩
    omega

/-- **BAND B: the 226 primes 1897 ≤ q ≤ 3697.** The same split with b in the high cover; the shift lands at f - 1 GE 318. -/
theorem bandB {q : ℕ} (hq : q ∈ W) (hlo : 1897 ≤ q) (hhi : q ≤ 3697) :
    ∃ a b , a ∈ S ∧ b ∈ S ∧ 18 * q = a + 107 * b := by
  have hW := mem_W hq
  set r := (18 * q) % 107
  set f := (18 * q) / 107
  have hdiv : 107 * f + r = 18 * q := Nat.div_add_mod (18 * q) 107
  have hrle : r < 107 := Nat.mod_lt (18 * q) (by omega : 0 < (107 : ℕ))
  by_cases hr2 : r = 2
  · refine ⟨ 109 , f - 1 , S_cover_low (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , S_cover_high (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , ?_ ⟩
    rw [hr2] at hdiv
    omega
  · refine ⟨ r , f , mem_S_small (by omega) hr2 , S_cover_high (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , ?_ ⟩
    omega

/-- **BAND C: the last 3 primes (3727, 3733, 3739).** Here b = 624 = SD 315 and a = 18 q - 66768 lies in [318 , 534] , which
the high cover owns. 66768 = 107 * 624, so the split is exact. -/
theorem bandC {q : ℕ} (hq : q ∈ W) (hlo : 3727 ≤ q) (hhi : q ≤ 3743) :
    ∃ a b , a ∈ S ∧ b ∈ S ∧ 18 * q = a + 107 * b := by
  refine ⟨ 18 * q - 66768 , 624 , S_cover_high (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , in_S_624 , ?_ ⟩
  omega

/-- **The two gaps are prime-by-prime.** These certify the gaps are no wider than the named primes below. -/
theorem gap1 : ∀ q ∈ Finset.Icc 1825 1896 , q.Prime → q = 1831 ∨ q = 1847 ∨ q = 1861 ∨ q = 1867 ∨ q = 1871 ∨ q = 1873 ∨ q = 1877 ∨ q = 1879 ∨ q = 1889 := by native_decide
theorem gap2 : ∀ q ∈ Finset.Icc 3698 3726 , q.Prime → q = 3701 ∨ q = 3709 ∨ q = 3719 := by native_decide

/-- **The twelve gap primes, each with its split** a + 107 b = 18 q , a and b subset sums of the divisors of 315. -/
theorem split_1831 : ∃ a b , a ∈ S ∧ b ∈ S ∧ 18 * 1831 = a + 107 * b :=
  ⟨ 537 , 303 , S_cover_high (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , S_cover_low (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , by norm_num ⟩
theorem split_1847 : ∃ a b , a ∈ S ∧ b ∈ S ∧ 18 * 1847 = a + 107 * b :=
  ⟨ 611 , 305 , S_cover_high (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , S_cover_low (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , by norm_num ⟩
theorem split_1861 : ∃ a b , a ∈ S ∧ b ∈ S ∧ 18 * 1861 = a + 107 * b :=
  ⟨ 542 , 308 , S_cover_high (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , in_S_308 , by norm_num ⟩
theorem split_1867 : ∃ a b , a ∈ S ∧ b ∈ S ∧ 18 * 1867 = a + 107 * b :=
  ⟨ 543 , 309 , S_cover_high (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , in_S_309 , by norm_num ⟩
theorem split_1871 : ∃ a b , a ∈ S ∧ b ∈ S ∧ 18 * 1871 = a + 107 * b :=
  ⟨ 615 , 309 , S_cover_high (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , in_S_309 , by norm_num ⟩
theorem split_1873 : ∃ a b , a ∈ S ∧ b ∈ S ∧ 18 * 1873 = a + 107 * b :=
  ⟨ 9 , 315 , S_cover_low (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , in_S_315 , by norm_num ⟩
theorem split_1877 : ∃ a b , a ∈ S ∧ b ∈ S ∧ 18 * 1877 = a + 107 * b :=
  ⟨ 81 , 315 , S_cover_low (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , in_S_315 , by norm_num ⟩
theorem split_1879 : ∃ a b , a ∈ S ∧ b ∈ S ∧ 18 * 1879 = a + 107 * b :=
  ⟨ 117 , 315 , S_cover_low (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , in_S_315 , by norm_num ⟩
theorem split_1889 : ∃ a b , a ∈ S ∧ b ∈ S ∧ 18 * 1889 = a + 107 * b :=
  ⟨ 297 , 315 , S_cover_low (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , in_S_315 , by norm_num ⟩
theorem split_3701 : ∃ a b , a ∈ S ∧ b ∈ S ∧ 18 * 3701 = a + 107 * b :=
  ⟨ 599 , 617 , S_cover_high (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , S_cover_high (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , by norm_num ⟩
theorem split_3709 : ∃ a b , a ∈ S ∧ b ∈ S ∧ 18 * 3709 = a + 107 * b :=
  ⟨ 529 , 619 , S_cover_high (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , S_cover_high (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , by norm_num ⟩
theorem split_3719 : ∃ a b , a ∈ S ∧ b ∈ S ∧ 18 * 3719 = a + 107 * b :=
  ⟨ 602 , 620 , S_cover_high (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , S_cover_high (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , by norm_num ⟩

theorem split_c1831 {q : ℕ} (h : q = 1831) : ∃ a b , a ∈ S ∧ b ∈ S ∧ 18 * q = a + 107 * b := by
  rw [h]
  exact split_1831
theorem split_c1847 {q : ℕ} (h : q = 1847) : ∃ a b , a ∈ S ∧ b ∈ S ∧ 18 * q = a + 107 * b := by
  rw [h]
  exact split_1847
theorem split_c1861 {q : ℕ} (h : q = 1861) : ∃ a b , a ∈ S ∧ b ∈ S ∧ 18 * q = a + 107 * b := by
  rw [h]
  exact split_1861
theorem split_c1867 {q : ℕ} (h : q = 1867) : ∃ a b , a ∈ S ∧ b ∈ S ∧ 18 * q = a + 107 * b := by
  rw [h]
  exact split_1867
theorem split_c1871 {q : ℕ} (h : q = 1871) : ∃ a b , a ∈ S ∧ b ∈ S ∧ 18 * q = a + 107 * b := by
  rw [h]
  exact split_1871
theorem split_c1873 {q : ℕ} (h : q = 1873) : ∃ a b , a ∈ S ∧ b ∈ S ∧ 18 * q = a + 107 * b := by
  rw [h]
  exact split_1873
theorem split_c1877 {q : ℕ} (h : q = 1877) : ∃ a b , a ∈ S ∧ b ∈ S ∧ 18 * q = a + 107 * b := by
  rw [h]
  exact split_1877
theorem split_c1879 {q : ℕ} (h : q = 1879) : ∃ a b , a ∈ S ∧ b ∈ S ∧ 18 * q = a + 107 * b := by
  rw [h]
  exact split_1879
theorem split_c1889 {q : ℕ} (h : q = 1889) : ∃ a b , a ∈ S ∧ b ∈ S ∧ 18 * q = a + 107 * b := by
  rw [h]
  exact split_1889
theorem split_c3701 {q : ℕ} (h : q = 3701) : ∃ a b , a ∈ S ∧ b ∈ S ∧ 18 * q = a + 107 * b := by
  rw [h]
  exact split_3701
theorem split_c3709 {q : ℕ} (h : q = 3709) : ∃ a b , a ∈ S ∧ b ∈ S ∧ 18 * q = a + 107 * b := by
  rw [h]
  exact split_3709
theorem split_c3719 {q : ℕ} (h : q = 3719) : ∃ a b , a ∈ S ∧ b ∈ S ∧ 18 * q = a + 107 * b := by
  rw [h]
  exact split_3719

/-- **EVERY WINDOW PRIME SPLITS.** The bands cover all 494 primes and the two gaps are the twelve lemmas above. -/
theorem split_of_window {q : ℕ} (hq : q ∈ W) :
    ∃ a b , a ∈ S ∧ b ∈ S ∧ 18 * q = a + 107 * b := by
  have hW := mem_W hq
  have h105 := hW.1
  have h3743 := hW.2.1
  have hp := hW.2.2.1
  by_cases hA : q ≤ 1824
  · exact bandA hq hA
  · by_cases hB : q ≤ 1896
    · have hcase := gap1 q (Finset.mem_Icc.mpr ⟨ by omega , hB ⟩) hp
      by_cases h1 : q = 1831
      · exact split_c1831 h1
      · by_cases h2 : q = 1847
        · exact split_c1847 h2
        · by_cases h3 : q = 1861
          · exact split_c1861 h3
          · by_cases h4 : q = 1867
            · exact split_c1867 h4
            · by_cases h5 : q = 1871
              · exact split_c1871 h5
              · by_cases h6 : q = 1873
                · exact split_c1873 h6
                · by_cases h7 : q = 1877
                  · exact split_c1877 h7
                  · by_cases h8 : q = 1879
                    · exact split_c1879 h8
                    · by_cases h9 : q = 1889
                      · exact split_c1889 h9
                      · exfalso
                        omega
    · by_cases hC : q ≤ 3697
      · exact bandB hq (by omega) hC
      · by_cases hD : q ≤ 3726
        · have hcase := gap2 q (Finset.mem_Icc.mpr ⟨ by omega , hD ⟩) hp
          by_cases g1 : q = 3701
          · exact split_c3701 g1
          · by_cases g2 : q = 3709
            · exact split_c3709 g2
            · by_cases g3 : q = 3719
              · exact split_c3719 g3
              · exfalso
                omega
        · exact bandC hq (by omega) h3743

/-- **THE 494-PRIME SWEEP: the leaf's line-42 premise is FALSE at every prime of the window at p = 107.** -/
theorem line42_throughout (q : ℕ) (hq : q ∈ W) : P42 q := by
  obtain ⟨ a , b , ha , hb , h ⟩ := split_of_window hq
  exact split_to_P42 ha hb h.symm

/-- The premise itself, negated: the b = 33705 branch has nothing to work with anywhere in its own abundance window. -/
theorem leaf42_false_throughout (q : ℕ) (hq : q ∈ W) : ¬ (¬ (P42 q)) :=
  fun h => h (line42_throughout q hq)

/-- **The partition is certified:** 253 + 9 + 226 + 3 + 3 = 494, so the bands and gaps are the whole window. -/
theorem partA : (W.filter (fun q => q ≤ 1824)).card = 253 := by native_decide
theorem partG1 : (W.filter (fun q => 1825 ≤ q ∧ q ≤ 1896)).card = 9 := by native_decide
theorem partB : (W.filter (fun q => 1897 ≤ q ∧ q ≤ 3697)).card = 226 := by native_decide
theorem partG2 : (W.filter (fun q => 3698 ≤ q ∧ q ≤ 3726)).card = 3 := by native_decide
theorem partC : (W.filter (fun q => 3727 ≤ q)).card = 3 := by native_decide
theorem part_sum : 253 + 9 + 226 + 3 + 3 = 494 := by omega

-- ============================================================================
-- THE LEAF'S BRIEF, LINES 39-42, VERBATIM, AT b = 33705 (the p = 107 branch)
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

/-- The proper-divisor sum of 33705, computed: 33687. -/
theorem Psum_33705 : ∑ d ∈ (33705 : ℕ).properDivisors, d = 33687 := by native_decide

/-- **The Z reading of the proper-divisor sum** (cover82's PZ_cast, the shape that keeps numerals out of the kernel's
recursion path; c21-87 lost a cycle to that trap). -/
theorem PZ_cast (n : ℕ) : (∑ d ∈ n.properDivisors, (d : ℤ)) = ((∑ d ∈ n.properDivisors, d : ℕ) : ℤ) := by
  rw [Nat.cast_sum]

/-- **The leaf's P at b = 33705 is 33687.** -/
theorem Pl_33705 : Pl 33705 = (33687 : ℤ) := by
  show (∑ d ∈ (33705 : ℕ).properDivisors, (d : ℤ)) = _
  rw [PZ_cast]
  exact_mod_cast Psum_33705

/-- **The leaf's G at b = 33705 is 18** (the gcd of 67392 and 67410). -/
theorem Gl_33705 : Gl 33705 = (18 : ℤ) := by
  show (Nat.gcd (sigma 1 33705) (2 * 33705) : ℤ) = _
  exact_mod_cast (by native_decide : Nat.gcd (sigma 1 33705) (2 * 33705) = 18)

/-- **The leaf's target E at b = 33705**, from the branch's closed form. -/
theorem El_107 (q : ℕ) (hq : q.Prime) (hqpd : ¬ (q ∣ 315 * 107)) :
    El 33705 q = (67392 : ℤ) - 18 * (q : ℤ) := by
  show EOf (33705 * q) = _
  rw [show (33705 : ℕ) * q = 315 * 107 * q from by rw [b_eq], E_107q q hq hqpd]

/-- **THE BRIDGE.** The brief's line-42 premise at b = 33705 IS the arithmetic statement sweep77's census runs, so the
sweep's kernel-checked Nat results say what the brief says. -/
theorem line42_bridge (q : ℕ) (hq : q.Prime) (hqpd : ¬ (q ∣ 315 * 107)) (hbound : 18 * q ≤ 67392) :
    Line42 33705 q ↔ ¬ ∃ s ⊆ (33705 : ℕ).divisors, s.sum id = 67392 - 18 * q := by
  have hE : El 33705 q = (67392 : ℤ) - 18 * (q : ℤ) := El_107 q hq hqpd
  have hcast : ((67392 - 18 * q : ℕ) : ℤ) = (67392 : ℤ) - 18 * (q : ℤ) := Nat.cast_sub hbound
  constructor
  · intro h ⟨ s, hs, hsum ⟩
    exact h ⟨ s, hs, by
      rw [hE, ← Nat.cast_sum]
      rw [show (∑ d ∈ s, d) = 67392 - 18 * q from hsum]
      exact hcast ⟩
  · intro h ⟨ s, hs, hsum ⟩
    refine h ⟨ s, hs, ?_ ⟩
    rw [← Nat.cast_sum, hE] at hsum
    rw [← hcast] at hsum
    exact Int.ofNat_inj.mp hsum

/-- **THE LEAF'S LINE-42 PREMISE FAILS AT EVERY PRIME OF THE p = 107 WINDOW** -- all 494 of them, in the brief's
integers. sweep77 swept this branch by hand at 14 primes; the band machine here does the whole window. -/
theorem premise42_fails_on_the_window {q : ℕ} (hq : q ∈ W) : ¬ Line42 33705 q := by
  obtain ⟨ h105, h3743, hqp, hqpd34 ⟩ := mem_W hq
  have hqpd : ¬ (q ∣ 315 * 107) := fun hd => hqpd34 (by rw [b_eq]; exact hd)
  intro hA
  exact (line42_bridge q hqp hqpd (by omega)).mp hA (line42_throughout q hq)

/-- **THE WHOLE p = 107 BRANCH IS VACUOUS, IN THE BRIEF'S OWN LANGUAGE.** At every one of the 494 window primes the
leaf's line-42 premise is false, so its hypothesis set has no member at b = 33705 and its implication holds throughout
the branch for the cheapest of reasons. This is the branch with the widest window in the 315 family. -/
theorem branch107_vacuous : ∀ q ∈ W, ¬ Line42 33705 q :=
  fun q hq => premise42_fails_on_the_window hq

end LaneVacua88

#print axioms LaneVacua88.branch107_vacuous
#print axioms LaneVacua88.premise42_fails_on_the_window
#print axioms LaneVacua88.line42_bridge
#print axioms LaneVacua88.Gl_33705
