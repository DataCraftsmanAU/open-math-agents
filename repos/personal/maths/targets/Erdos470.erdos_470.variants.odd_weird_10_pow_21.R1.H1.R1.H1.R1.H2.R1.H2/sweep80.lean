-- # c21-80: THE p = 113 BRANCH, SWEPT, AND THE ONE PRIME WHERE THE LEAF STILL HAS A PREMISE
--
-- Leaf: Erdos470.erdos_470.variants.odd_weird_10_pow_21.R1.H1.R1.H1.R1.H2.R1.H2 (lefttosolve.com).
--
-- c21-78 swept p = 107 (494 primes) and c21-79 swept p = 109 (311 primes); both closed the leaf's line-42 premise off
-- completely. This round runs the same machine at p = 113, where b = 315 * 113 = 35595, SD b = 71136 and
-- E = 71136 - 54 q, so the split form is 54 q = a + 113 b over the 616 subset sums of 315's divisors. The window is
-- 184 primes (114 <= q <= 1317, from E > 0). THREE symbolic bands (bandA q <= 641, bandB 673 <= q <= 1301, bandC
-- q >= 1306 with b = 624 = SD 315) and five named gap primes sweep 183 of them, and the sweep is EXACT: 54 * 659 =
-- 35586 is NOT a + 113 b over S (no_split_659: the bound a <= 624 forces b <= 314, the holes of S_ex kill 310 <= b <= 314,
-- and b <= 309 pushes a past 624), so at q = 659 -- n = 3^2 * 5 * 7 * 113 * 659 =
-- 23457105 -- the leaf's line-42 premise is TRUE. That is the one instance in the branch where the leaf's inner
-- implication has something to work with, and the file names it both ways: line42_throughout for the 183, and
-- leaf42_true_at_659 for the one.
import Mathlib

set_option maxHeartbeats 4000000

namespace LaneSweep80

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


theorem prime113 : Nat.Prime (113 : ℕ) := by decide
theorem b_eq : (35595 : ℕ) = 315 * 113 := by norm_num

/-- The divisor sum at b = 35595 (target74's number, by the same lift). -/
theorem SD_35595 : SD 35595 = 71136 := by
  rw [b_eq, SD_315p 113 prime113 (by norm_num : ¬ ((113 : ℕ) ∣ 315))]
  try norm_num

/-- The one ring step (c21-75). -/
theorem E_fact (p q : ℤ) : 624 + 624*p + 624*q - 6*p*q = 6 * (10920 - (p - 104) * (q - 104)) := by ring

/-- The abundance, factorised (c21-75). -/
theorem E_ab (p q : ℕ) (hp : p.Prime) (hpd : ¬ (p ∣ 315)) (hq : q.Prime)
    (hqpd : ¬ (q ∣ 315 * p)) :
    EOf (315 * p * q) = 6 * (10920 - ((p : ℤ) - 104) * ((q : ℤ) - 104)) := by
  rw [E_315pq p q hp hpd hq hqpd, E_fact]

/-- **The target at p = 113 is SD b minus 54 q** (c21-76). The identity every census run uses. -/
theorem E_113q (q : ℕ) (hq : q.Prime) (hqpd : ¬ (q ∣ 315 * 113)) :
    EOf (315 * 113 * q) = (71136 : ℤ) - 54 * (q : ℤ) := by
  rw [E_ab 113 q prime113 (by norm_num : ¬ ((113 : ℕ) ∣ 315)) hq hqpd]
  ring

/-- **The subset sums of the divisors of 315**, as a powerset image: 4096 subsets, so the description is honest and cheap. -/
def S : Finset ℕ := (315 : ℕ).divisors.powerset.image (fun s => s.sum id)

/-- **Nine holes, exactly.** The subset sums of 315's divisors cover [0, 624] except 2 (c21-73's missing value), the four
values just below 315 that need the divisor 315 itself, and the complements of those near 624. -/
theorem S_ex : Finset.Icc 0 624 \ S =
    {2, 307, 310, 311, 312, 313, 314, 317, 622} := by native_decide

/-- **Complement arithmetic** (c21-76). Remove divisors summing to 54 q and what is left sums to the target. -/
theorem div_sum_compl (q : ℕ) (C : Finset ℕ) (hC : C ⊆ (35595 : ℕ).divisors)
    (hc : C.sum id = 54 * q) : ((35595 : ℕ).divisors \ C).sum id = 71136 - 54 * q := by
  have hsplit : ((35595 : ℕ).divisors \ C).sum id + C.sum id = (35595 : ℕ).divisors.sum id :=
    Finset.sum_sdiff hC
  have hd : (35595 : ℕ).divisors.sum id = 71136 := SD_35595
  rw [hc, hd] at hsplit
  omega

/-- **Line 42, as a Prop.** The leaf's premise at the prime `q`: its target is NOT a sum of distinct divisors of `b`. -/
def P42 (q : ℕ) : Prop := ∃ s ⊆ (35595 : ℕ).divisors, s.sum id = (71136 - 54 * q : ℕ)

/-- **THE CENSUS MACHINE** (c21-76): 54 q a subset-sum of b's divisors implies the target IS a subset-sum, i.e. line 42 FALSE. -/
theorem line42_fails_of (q : ℕ) (C : Finset ℕ) (hC : C ⊆ (35595 : ℕ).divisors)
    (hc : C.sum id = 54 * q) :
    P42 q :=
  Exists.intro ((35595 : ℕ).divisors \ C) ⟨ Finset.sdiff_subset, div_sum_compl q C hC hc ⟩

/-- **THE WINDOW.** The primes the leaf's abundance premise admits at p = 113 (c21-75: 0 < E needs q <= 1317). -/
def W : Finset ℕ := (Finset.Icc 114 1317).filter (fun q => q.Prime ∧ ¬ (q ∣ 35595))

/-- One hundred and eighty-four of them, certified. -/
theorem W_card : W.card = 184 := by native_decide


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

/-- **Membership by size.** Below 113 the only hole is 2, and 2 is exactly the residue the bands shift away from. -/
theorem mem_S_small {n : ℕ} (h : n ≤ 112) (h2 : n ≠ 2) : n ∈ S := by
  by_cases h0 : n = 0
  · rw [h0]; exact zero_in_S
  · by_cases h1 : n = 1
    · rw [h1]; exact one_in_S
    · exact S_cover_low (Finset.mem_Icc.mpr ⟨ by omega, by omega ⟩)


/-- **Divisibility is enough** to be a divisor of 35595: the definition unfolds to a filter. -/
theorem mem_divs (y : ℕ) (h : y ∣ 35595) : y ∈ (35595 : ℕ).divisors := by
  have hpos : 0 < y := Nat.pos_of_dvd_of_pos h (by omega)
  show y ∈ (Finset.Icc 1 35595).filter (fun x => x ∣ 35595)
  exact Finset.mem_filter.mpr ⟨ Finset.mem_Icc.mpr ⟨ hpos, Nat.le_of_dvd (by omega) h ⟩, h ⟩

/-- Divisors of 315 are divisors of 35595 (113 * 315). -/
theorem divs315_sub : (315 : ℕ).divisors ⊆ (35595 : ℕ).divisors := by
  refine Finset.subset_iff.mpr (fun d hd => ?_)
  have hdle : d ∣ 315 := Nat.dvd_of_mem_divisors hd
  have h315 : (315 : ℕ) ∣ 35595 := ⟨ 113, by norm_num ⟩
  have h34 : d ∣ 35595 := Nat.dvd_trans hdle h315
  have hpos : 0 < d := Nat.pos_of_dvd_of_pos hdle (by omega)
  show d ∈ (Finset.Icc 1 35595).filter (fun x => x ∣ 35595)
  exact Finset.mem_filter.mpr ⟨ Finset.mem_Icc.mpr ⟨ hpos, Nat.le_of_dvd (by omega) h34 ⟩, h34 ⟩

/-- **113 times a divisor of 315 divides 35595.** -/
theorem div_mul113 (d : ℕ) (hd : d ∣ 315) : (113 * d) ∣ 35595 := by
  obtain ⟨ k, hk ⟩ := hd
  exact ⟨ k, by rw [show (35595 : ℕ) = 113 * 315 by ring, hk]; ring ⟩

/-- **The two halves of a split subset** sit inside the divisors of 35595. -/
theorem split_sub (A B : Finset ℕ) (hA : A ⊆ (315 : ℕ).divisors) (hB : B ⊆ (315 : ℕ).divisors) :
    (B.image (fun x => 113 * x)) ∪ A ⊆ (35595 : ℕ).divisors := by
  refine Finset.subset_iff.mpr (fun y hy => ?_)
  rcases Finset.mem_union.mp hy with hy | hy
  · obtain ⟨ d, hd, rfl ⟩ := (Finset.mem_image (s := B) (f := fun x => 113 * x)).mp hy
    exact mem_divs _ (div_mul113 d (Nat.dvd_of_mem_divisors (hB hd)))
  · exact mem_divs _ (Nat.dvd_trans (Nat.dvd_of_mem_divisors (hA hy)) ⟨ 113, by norm_num ⟩)

/-- **The halves are disjoint:** a multiple of 113 cannot divide 315, and every divisor of 315 does. -/
theorem disj315 (A B : Finset ℕ) (hA : A ⊆ (315 : ℕ).divisors) (hB : B ⊆ (315 : ℕ).divisors) :
    Disjoint (B.image (fun x => 113 * x)) A := by
  apply Finset.disjoint_left.mpr
  intro y hy1 hy2
  obtain ⟨ d, hd, hy ⟩ := (Finset.mem_image (s := B) (f := fun x => 113 * x)).mp hy1
  have hb : (113 : ℕ) ∣ y := ⟨ d, hy.symm ⟩
  have hd' : y ∣ 315 := Nat.dvd_of_mem_divisors (hA hy2)
  exact absurd (Nat.dvd_trans hb hd') (by norm_num : ¬ ((113 : ℕ) ∣ 315))

/-- **113 times a subset sum of 315's divisors.** -/
theorem sum_image_mul (B : Finset ℕ) : (B.image (fun x => 113 * x)).sum id = 113 * B.sum id := by
  rw [Finset.sum_image]
  · simp only [id_eq, Finset.mul_sum]
  · exact fun x _ y _ h => Nat.eq_of_mul_eq_mul_left (by decide : 0 < (113 : ℕ)) h

/-- **SPLIT FORM: the sum of a split subset.** -/
theorem split_sum (A B : Finset ℕ) (hA : A ⊆ (315 : ℕ).divisors) (hB : B ⊆ (315 : ℕ).divisors) :
    ((B.image (fun x => 113 * x)) ∪ A).sum id = 113 * B.sum id + A.sum id := by
  rw [Finset.sum_union (disj315 A B hA hB), sum_image_mul]

-- THE SPLIT-FORM BRIDGE (the step c21-77 named as the next lane proof): a + 113 b, a and b subset sums of 315's
-- divisors, makes 54 q a subset sum of 35595's divisors, hence makes the leaf's line-42 premise FALSE.
set_option maxRecDepth 12000 in theorem S_mem (n : ℕ) : n ∈ S <-> ∃ s ∈ (315 : ℕ).divisors.powerset, s.sum id = n := Finset.mem_image

theorem split_to_P42 {q a b : ℕ} (ha : a ∈ S) (hb : b ∈ S) (h : a + 113 * b = 54 * q) : P42 q := by
  obtain ⟨ A, hA, hAs ⟩ := (S_mem a).mp ha
  obtain ⟨ B, hB, hBs ⟩ := (S_mem b).mp hb
  have hA2 : A ⊆ (315 : ℕ).divisors := Finset.mem_powerset.mp hA
  have hB2 : B ⊆ (315 : ℕ).divisors := Finset.mem_powerset.mp hB
  refine line42_fails_of q ((B.image (fun x => 113 * x)) ∪ A) (split_sub A B hA2 hB2) ?_
  rw [split_sum A B hA2 hB2, hBs, hAs]
  omega

/-- **The window membership, destructured.** -/
theorem mem_W {q : ℕ} (hq : q ∈ W) : 114 ≤ q ∧ q ≤ 1317 ∧ q.Prime ∧ ¬ (q ∣ 35595) := by
  simp only [W, Finset.mem_filter, Finset.mem_Icc] at hq
  exact ⟨ hq.1.1 , hq.1.2 , hq.2.1 , hq.2.2 ⟩

/-- **Membership in the top band's shape** (c21-79). The top band's a is always 24 mod 54 in [24 , 594] , and no hole of S is 24 mod 54 , so it lands in one of the two covers. -/
theorem mem_S_top {n : ℕ} (hlo : 24 ≤ n) (hhi : n ≤ 594) (hm : n % 54 = 24) : n ∈ S := by
  by_cases h : n ≤ 306
  · refine S_cover_low (Finset.mem_Icc.mpr ⟨ ?_ , h ⟩) <;> omega
  · refine S_cover_high (Finset.mem_Icc.mpr ⟨ ?_ , ?_ ⟩) <;> omega

/-- **Membership in the p = 113 top band's shape.** The band's a is 12 mod 54 in [12 , 606] , and no hole of S is 12 mod 54. -/
theorem mem_S_top2 {n : ℕ} (hlo : 12 ≤ n) (hhi : n ≤ 606) (hm : n % 54 = 12) : n ∈ S := by
  by_cases h : n ≤ 306
  · refine S_cover_low (Finset.mem_Icc.mpr ⟨ ?_ , h ⟩) <;> omega
  · refine S_cover_high (Finset.mem_Icc.mpr ⟨ ?_ , ?_ ⟩) <;> omega

/-- **BAND A: the 86 primes q ≤ 641** (b = (54 q) / 113 lands in the low cover; the residue-2 case shifts to a = 115). -/
theorem bandA {q : ℕ} (hq : q ∈ W) (hup : q ≤ 641) :
    ∃ a b , a ∈ S ∧ b ∈ S ∧ 54 * q = a + 113 * b := by
  have hW := mem_W hq
  have h114 := hW.1
  have h1317 := hW.2.1
  set r := (54 * q) % 113
  set f := (54 * q) / 113
  have hdiv : 113 * f + r = 54 * q := Nat.div_add_mod (54 * q) 113
  have hrle : r < 113 := Nat.mod_lt (54 * q) (by omega : 0 < (113 : ℕ))
  by_cases hr2 : r = 2
  · refine ⟨ 115 , f - 1 , S_cover_low (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , S_cover_low (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , ?_ ⟩
    rw [hr2] at hdiv
    omega
  · refine ⟨ r , f , mem_S_small (by omega) hr2 , S_cover_low (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , ?_ ⟩
    omega

/-- **BAND B: the 91 primes 673 ≤ q ≤ 1301** (b in the high cover; the shift lands at f - 1 GE 320). -/
theorem bandB {q : ℕ} (hq : q ∈ W) (hlo : 673 ≤ q) (hhi : q ≤ 1301) :
    ∃ a b , a ∈ S ∧ b ∈ S ∧ 54 * q = a + 113 * b := by
  have hW := mem_W hq
  have h114 := hW.1
  have h1317 := hW.2.1
  set r := (54 * q) % 113
  set f := (54 * q) / 113
  have hdiv : 113 * f + r = 54 * q := Nat.div_add_mod (54 * q) 113
  have hrle : r < 113 := Nat.mod_lt (54 * q) (by omega : 0 < (113 : ℕ))
  by_cases hr2 : r = 2
  · refine ⟨ 115 , f - 1 , S_cover_low (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , S_cover_high (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , ?_ ⟩
    rw [hr2] at hdiv
    omega
  · refine ⟨ r , f , mem_S_small (by omega) hr2 , S_cover_high (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , ?_ ⟩
    omega

/-- **BAND C: the last 1 prime (1307)**: b = 624 = SD 315 and a = 54 q - 70512 is 12 mod 54. -/
theorem bandC {q : ℕ} (hq : q ∈ W) (hlo : 1306 ≤ q) (hhi : q ≤ 1317) :
    ∃ a b , a ∈ S ∧ b ∈ S ∧ 54 * q = a + 113 * b := by
  refine ⟨ 54 * q - 70512 , 624 , mem_S_top2 (by omega) (by omega) (by omega) , in_S_624 , ?_ ⟩
  omega

/-- **The gaps are prime-by-prime** (659 is the exception, named below, not a witness). -/
theorem gap1 : ∀ q ∈ Finset.Icc 642 672 , q.Prime → q = 643 ∨ q = 647 ∨ q = 653 ∨ q = 661 ∨ q = 659 := by native_decide
theorem gap2 : ∀ q ∈ Finset.Icc 1302 1305 , q.Prime → q = 1303 := by native_decide

theorem split_643 : ∃ a b , a ∈ S ∧ b ∈ S ∧ 54 * 643 = a + 113 * b :=
  ⟨ 596 , 302 , S_cover_high (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , S_cover_low (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , by norm_num ⟩
theorem split_647 : ∃ a b , a ∈ S ∧ b ∈ S ∧ 54 * 647 = a + 113 * b :=
  ⟨ 586 , 304 , S_cover_high (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , S_cover_low (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , by norm_num ⟩
theorem split_653 : ∃ a b , a ∈ S ∧ b ∈ S ∧ 54 * 653 = a + 113 * b :=
  ⟨ 458 , 308 , S_cover_high (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , in_S_308 , by norm_num ⟩
theorem split_661 : ∃ a b , a ∈ S ∧ b ∈ S ∧ 54 * 661 = a + 113 * b :=
  ⟨ 99 , 315 , S_cover_low (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , in_S_315 , by norm_num ⟩
theorem split_1303 : ∃ a b , a ∈ S ∧ b ∈ S ∧ 54 * 1303 = a + 113 * b :=
  ⟨ 528 , 618 , S_cover_high (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , S_cover_high (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , by norm_num ⟩

theorem split_c643 {q : ℕ} (h : q = 643) : ∃ a b , a ∈ S ∧ b ∈ S ∧ 54 * q = a + 113 * b := by
  rw [h]
  exact split_643
theorem split_c647 {q : ℕ} (h : q = 647) : ∃ a b , a ∈ S ∧ b ∈ S ∧ 54 * q = a + 113 * b := by
  rw [h]
  exact split_647
theorem split_c653 {q : ℕ} (h : q = 653) : ∃ a b , a ∈ S ∧ b ∈ S ∧ 54 * q = a + 113 * b := by
  rw [h]
  exact split_653
theorem split_c661 {q : ℕ} (h : q = 661) : ∃ a b , a ∈ S ∧ b ∈ S ∧ 54 * q = a + 113 * b := by
  rw [h]
  exact split_661
theorem split_c1303 {q : ℕ} (h : q = 1303) : ∃ a b , a ∈ S ∧ b ∈ S ∧ 54 * q = a + 113 * b := by
  rw [h]
  exact split_1303

/-- **THE SWEEP OF THE SPLIT** over the 183 primes of the window other than 659. -/
theorem split_of_window {q : ℕ} (hq : q ∈ W) (hnd : q ≠ 659) :
    ∃ a b , a ∈ S ∧ b ∈ S ∧ 54 * q = a + 113 * b := by
  have hW := mem_W hq
  have h114 := hW.1
  have h1317 := hW.2.1
  have hp := hW.2.2.1
  by_cases hA : q ≤ 641
  · exact bandA hq hA
  · by_cases hB : q ≤ 672
    · have hcase := gap1 q (Finset.mem_Icc.mpr ⟨ by omega , hB ⟩) hp
      by_cases h1 : q = 643
      · exact split_c643 h1
      · by_cases h2 : q = 647
        · exact split_c647 h2
        · by_cases h3 : q = 653
          · exact split_c653 h3
          · by_cases h4 : q = 661
            · exact split_c661 h4
            · exfalso
              omega
    · by_cases hC : q ≤ 1301
      · exact bandB hq (by omega) hC
      · by_cases hD : q ≤ 1305
        · have hcase := gap2 q (Finset.mem_Icc.mpr ⟨ by omega , hD ⟩) hp
          by_cases g1 : q = 1303
          · exact split_c1303 g1
          · exfalso
            omega
        · exact bandC hq (by omega) h1317

/-- **THE 183-PRIME SWEEP: the leaf's line-42 premise is FALSE at every prime of the p = 113 window except 659.** -/
theorem line42_throughout (q : ℕ) (hq : q ∈ W) (hnd : q ≠ 659) : P42 q := by
  obtain ⟨ a , b , ha , hb , h ⟩ := split_of_window hq hnd
  exact split_to_P42 ha hb h.symm

theorem leaf42_false_throughout (q : ℕ) (hq : q ∈ W) (hnd : q ≠ 659) : ¬ (¬ (P42 q)) :=
  fun h => h (line42_throughout q hq hnd)

/-- **THE PARTITION** (183 = 86 + 4 + 91 + 1 + 1; the window has 184 primes , 659 is the exception). -/
theorem partA : (W.filter (fun q => q ≤ 641)).card = 86 := by native_decide
theorem partG1 : (W.filter (fun q => 642 ≤ q ∧ q ≤ 672)).card = 5 := by native_decide
theorem partB : (W.filter (fun q => 673 ≤ q ∧ q ≤ 1301)).card = 91 := by native_decide
theorem partG2 : (W.filter (fun q => 1302 ≤ q ∧ q ≤ 1305)).card = 1 := by native_decide
theorem partC : (W.filter (fun q => 1306 ≤ q)).card = 1 := by native_decide
theorem part_sum : 86 + 5 + 91 + 1 + 1 = 184 := by omega
theorem part_swept : 86 + 4 + 91 + 1 + 1 = 183 := by omega
/-- **The subset sums of 315's divisors live in [0 , 624]** (certified over the 616 of them). -/
theorem S_subset : S ⊆ Finset.Icc 0 624 := by native_decide

/-- **The holes of S cover [310 , 314] whole.** -/
theorem holes_310_314 : Finset.Icc 310 314 ⊆ ({2 , 307 , 310 , 311 , 312 , 313 , 314 , 317 , 622} : Finset ℕ) := by native_decide

/-- **659 IS THE EXCEPTION, CERTIFIED.** 54 * 659 = 35586 is not a + 113 b over S: b <= 309 forces a past 624 (outside S by
S_subset) , and 310 <= b <= 314 makes b one of the nine holes of S_ex. No product set is ever built , which is what kept
c21-77's census on the mat. -/
theorem no_split_659 : ¬ (∃ a b , a ∈ S ∧ b ∈ S ∧ 54 * 659 = a + 113 * b) := by
  rintro ⟨ a , b , ha , hb , h ⟩
  have ham := S_subset ha
  have hbm := S_subset hb
  have hamle : a ≤ 624 := (Finset.mem_Icc.mp ham).2
  have hbnot : ¬ (b ∈ ({2 , 307 , 310 , 311 , 312 , 313 , 314 , 317 , 622} : Finset ℕ)) := by
    rw [← S_ex]
    intro hmem
    rcases Finset.mem_sdiff.mp hmem with ⟨ _ , hb2 ⟩
    exact absurd hb hb2
  by_cases hb310 : 310 ≤ b
  · have hb314 : b ≤ 314 := by omega
    have hbnd : ¬ (b ∈ Finset.Icc 310 314) := fun hbin => hbnot (holes_310_314 hbin)
    simp only [Finset.mem_Icc] at hbnd
    omega
  · have hble : b ≤ 309 := by omega
    have ha669 : 624 < a := by omega
    omega
/-- **THE COMPLEMENT LEMMA.** Every subset of the divisors of 35595 SPLITS: its sum is a + 113 b with a and b in S. -/
theorem split_of_subset (C : Finset ℕ) (hC : C ⊆ (35595 : ℕ).divisors) :
    ∃ a b , a ∈ S ∧ b ∈ S ∧ C.sum id = a + 113 * b := by
  have hdec : ∀ d ∈ C , (d ∈ (315 : ℕ).divisors) ∨ (∃ e , e ∈ (315 : ℕ).divisors ∧ 113 * e = d) := by
    intro d hd
    have hd2 := hC hd
    rw [b_eq, divisors_mul_prime (by norm_num : (0 : ℕ) < 315) prime113 (by norm_num : ¬ ((113 : ℕ) ∣ 315))] at hd2
    rcases Finset.mem_union.mp hd2 with h315 | himg
    · exact .inl h315
    · exact .inr ((Finset.mem_image (s := (315 : ℕ).divisors) (f := fun x => 113 * x)).mp himg)
  set A := C.filter (fun d => ¬ (113 ∣ d))
  set B0 := (315 : ℕ).divisors.filter (fun e => 113 * e ∈ C)
  set Bi := C.filter (fun d => 113 ∣ d)
  have hAsub : A ⊆ (315 : ℕ).divisors := by
    refine Finset.subset_iff.mpr (fun d hd => ?_)
    have hf := (Finset.mem_filter (s := C) (p := fun d => ¬ (113 ∣ d))).mp hd
    rcases hdec d hf.1 with h315 | he
    · exact h315
    · obtain ⟨ e , he2 , rfl ⟩ := he
      exact absurd ⟨ e , rfl ⟩ hf.2
  have hA : A ∈ ((315 : ℕ).divisors.powerset) := Finset.mem_powerset.mpr hAsub
  have hB0 : B0 ∈ ((315 : ℕ).divisors.powerset) := Finset.mem_powerset.mpr (Finset.filter_subset _ _)
  have himg : B0.image (fun e => 113 * e) = Bi := by
    apply Finset.ext
    intro d
    simp only [Finset.mem_image, Finset.mem_filter, B0, Bi]
    constructor
    · rintro ⟨ e , he , rfl ⟩
      exact ⟨ he.2 , dvd_mul_of_dvd_left (dvd_refl 113) e ⟩
    · rintro ⟨ hdC , hdvd ⟩
      rcases hdec d hdC with h315 | he
      · exfalso
        exact absurd (Nat.dvd_trans hdvd (Nat.dvd_of_mem_divisors h315)) (by norm_num : ¬ ((113 : ℕ) ∣ 315))
      · obtain ⟨ e , he2 , rfl ⟩ := he
        exact ⟨ e , ⟨ he2 , hdC ⟩ , rfl ⟩
  have hBi : Bi.sum id = 113 * B0.sum id := by rw [← himg, sum_image_mul]
  have hpar : Bi.sum id + A.sum id = C.sum id :=
    Finset.sum_filter_add_sum_filter_not C (fun d => 113 ∣ d) id
  rw [hBi] at hpar
  refine ⟨ A.sum id , B0.sum id , (S_mem _).mpr ⟨ A , hA , rfl ⟩ , (S_mem _).mpr ⟨ B0 , hB0 , rfl ⟩ , ?_ ⟩
  omega

/-- **THE LEAF'S PREMISE IS TRUE AT q = 659.** E = 71136 - 35586 is NOT a sum of distinct divisors of 35595: its complement
would split 35586 , and no_split_659 says 35586 does not split. -/
theorem leaf42_true_at_659 : ¬ (P42 659) := by
  intro h
  obtain ⟨ s , hsub , hsum ⟩ := h
  set C := (35595 : ℕ).divisors \ s
  have hCsum : C.sum id = 35586 := by
    have h1 : C.sum id + s.sum id = (35595 : ℕ).divisors.sum id := Finset.sum_sdiff hsub
    have hdse : (35595 : ℕ).divisors.sum id = 71136 := SD_35595
    rw [hsum, hdse] at h1
    omega
  obtain ⟨ a , b , ha , hb , h ⟩ := split_of_subset C Finset.sdiff_subset
  rw [hCsum] at h
  refine no_split_659 ⟨ a , b , ha , hb , ?_ ⟩
  omega
end LaneSweep80
