-- # c21-85: THE SAME VERDICT AT THE OTHER SURVIVING PRIME, IN THE LEAF'S OWN LANGUAGE
--
-- Leaf: Erdos470.erdos_470.variants.odd_weird_10_pow_21.R1.H1.R1.H1.R1.H2.R1.H2 (lefttosolve.com).
--
-- c21-84 put the leaf's brief lines 38-48 on the page verbatim and used them to show that the p = 149 branch is vacuous:
-- line 42 fails at 32 of its 33 window primes, and at the surviving prime q = 173 the leaf's line-44 hypothesis fails
-- because E = 46890 sits above P = 46665. This round runs the identical machinery at the OTHER branch the family leaves
-- standing: b = 35595 = 315 * 113, where sweep80 proved the leaf's line-42 premise TRUE at q = 659 (n = 23457105).
-- The same six definitions (Pl, Rl, Gl, El, Line42, Line44) are transcribed from the brief; line42_bridge moves
-- sweep80's 184-prime census into the brief's integers, so premise42_fails_on_the_window gives the premise FALSE at 183
-- of the window primes and premise42_true_at_659 gives it TRUE at 659. And AT 659 THE LINE-44 HYPOTHESIS FAILS TOO: the
-- leaf's L = 3, g = 2 instance is exactly cover83's four facts (hb2, coverage on [3 , P-3] to 35538, density at g = 2,
-- 150 <= P), and its conclusion asks for E < 3 while El_659 prices the target at E = 35550 = P + 9 (Gl_35595 = 18).
-- dens_Pl_g2 again proves the brief's density premise as the brief states it -- over ALL of [0 , P), with the endpoints
-- 0, 1, 2, P-2, P-1 met by the subsums 0, 1, 1, P-3, P-1 (Rl_top = the 23-rung ladder without the divisor 1).
-- COROLLARY branch113_vacuous: the leaf's hypothesis set is unsatisfiable at every instance of b = 315 * 113. With
-- branch149_vacuous (c21-84) the 315 family is now closed IN THE BRIEF'S OWN LANGUAGE: at every (b, q) the family admits,
-- one of the leaf's own premises fails, so its inner implication is vacuous at all of them.
-- Lane assets: sweep80.lean (the p = 113 sweep) and cover83.lean (the coverage ladder at 35595), restated here so this
-- file is self-contained over Mathlib. Tree credit: @AndrewRegnier, reduction artnoage (PR 97438).

import Mathlib

set_option maxHeartbeats 4000000

namespace LaneVacua85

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

def CoveredOn (D : Finset ℕ) (N : ℤ) : Prop :=
  ∀ y : ℤ, (3 : ℤ) ≤ y → y ≤ N → ∃ s ⊆ D, ∑ d ∈ s, (d : ℤ) = y

/-- **THE EXTENSION LEMMA** (ladder66, restated). A fresh divisor `d` with `d <= N - 2` extends `[3, N]` to
`[3, N + d]`: below `N + 1` the old witness works, from `N + 1` up `y = d + (y - d)` and `d` joins the witness set. -/
theorem extend {D : Finset ℕ} {d : ℕ} (hdD : ¬ (d ∈ D)) {N : ℤ} (hcov : CoveredOn D N)
    (hstep : (d : ℤ) ≤ N - 2) : CoveredOn (insert d D) (N + d) := by
  intro y h3 hy
  rcases lt_or_ge y (N + 1) with h | h
  · obtain ⟨s, hs, hsum⟩ := hcov y h3 (by omega)
    exact ⟨s, Finset.Subset.trans hs (Finset.subset_insert d D), hsum⟩
  · obtain ⟨s, hs, hsum⟩ := hcov (y - (d : ℤ)) (by omega) (by omega)
    refine ⟨insert d s, Finset.insert_subset_insert d hs, ?_⟩
    rw [Finset.sum_insert (fun hm => hdD (hs hm))]
    omega

/-- The five smallest proper divisors of 315: the base of the ladder. -/
def D0 : Finset ℕ := {1, 3, 5, 7, 9}

/-- **The base, computed.** Every `y` in `[3, 22]` is a sum of distinct elements of `D0` (23 is not one: the total is
25 and 2 is not a subsum). -/
theorem coverage_D0 : CoveredOn D0 22 := by
  intro y h1 h2
  obtain ⟨s, hs, hsum⟩ := by
    have : ∃ s ∈ D0.powerset, ∑ d ∈ s, (d : ℤ) = y := by interval_cases y <;> decide
    exact this
  exact ⟨s, Finset.mem_powerset.mp hs, hsum⟩

/-- `S0`: the eleven proper divisors of 315. Six rungs lift `[3, 22]` to `[3, 306]` (ladder66). -/
abbrev S0 : Finset ℕ := insert 105 (insert 63 (insert 45 (insert 35 (insert 21 (insert 15 D0)))))

theorem coverage_S0 : CoveredOn S0 306 := by
  have c1 : CoveredOn (insert 15 D0) 37 := extend (by decide) coverage_D0 (by norm_num)
  have c2 : CoveredOn (insert 21 (insert 15 D0)) 58 := extend (by decide) c1 (by norm_num)
  have c3 : CoveredOn (insert 35 (insert 21 (insert 15 D0))) 93 := extend (by decide) c2 (by norm_num)
  have c4 : CoveredOn (insert 45 (insert 35 (insert 21 (insert 15 D0)))) 138 := extend (by decide) c3 (by norm_num)
  have c5 : CoveredOn (insert 63 (insert 45 (insert 35 (insert 21 (insert 15 D0))))) 201 :=
    extend (by decide) c4 (by norm_num)
  exact extend (by decide) c5 (by norm_num)
/-- **Rung 1.** `113 <= 306 - 2`, so the covered range reaches `419`. -/
abbrev S1 : Finset ℕ := insert 113 S0
theorem coverage_S1 : CoveredOn S1 419 := extend (by decide) coverage_S0 (by norm_num)

/-- **Rung 2.** `315 <= 419 - 2`, so the covered range reaches `734`. -/
abbrev S2 : Finset ℕ := insert 315 S1
theorem coverage_S2 : CoveredOn S2 734 := extend (by decide) coverage_S1 (by norm_num)

/-- **Rung 3.** `339 <= 734 - 2`, so the covered range reaches `1073`. -/
abbrev S3 : Finset ℕ := insert 339 S2
theorem coverage_S3 : CoveredOn S3 1073 := extend (by decide) coverage_S2 (by norm_num)

/-- **Rung 4.** `565 <= 1073 - 2`, so the covered range reaches `1638`. -/
abbrev S4 : Finset ℕ := insert 565 S3
theorem coverage_S4 : CoveredOn S4 1638 := extend (by decide) coverage_S3 (by norm_num)

/-- **Rung 5.** `791 <= 1638 - 2`, so the covered range reaches `2429`. -/
abbrev S5 : Finset ℕ := insert 791 S4
theorem coverage_S5 : CoveredOn S5 2429 := extend (by decide) coverage_S4 (by norm_num)

/-- **Rung 6.** `1017 <= 2429 - 2`, so the covered range reaches `3446`. -/
abbrev S6 : Finset ℕ := insert 1017 S5
theorem coverage_S6 : CoveredOn S6 3446 := extend (by decide) coverage_S5 (by norm_num)

/-- **Rung 7.** `1695 <= 3446 - 2`, so the covered range reaches `5141`. -/
abbrev S7 : Finset ℕ := insert 1695 S6
theorem coverage_S7 : CoveredOn S7 5141 := extend (by decide) coverage_S6 (by norm_num)

/-- **Rung 8.** `2373 <= 5141 - 2`, so the covered range reaches `7514`. -/
abbrev S8 : Finset ℕ := insert 2373 S7
theorem coverage_S8 : CoveredOn S8 7514 := extend (by decide) coverage_S7 (by norm_num)

/-- **Rung 9.** `3955 <= 7514 - 2`, so the covered range reaches `11469`. -/
abbrev S9 : Finset ℕ := insert 3955 S8
theorem coverage_S9 : CoveredOn S9 11469 := extend (by decide) coverage_S8 (by norm_num)

/-- **Rung 10.** `5085 <= 11469 - 2`, so the covered range reaches `16554`. -/
abbrev S10 : Finset ℕ := insert 5085 S9
theorem coverage_S10 : CoveredOn S10 16554 := extend (by decide) coverage_S9 (by norm_num)

/-- **Rung 11.** `7119 <= 16554 - 2`, so the covered range reaches `23673`. -/
abbrev S11 : Finset ℕ := insert 7119 S10
theorem coverage_S11 : CoveredOn S11 23673 := extend (by decide) coverage_S10 (by norm_num)

/-- **Rung 12.** `11865 <= 23673 - 2`, so the covered range reaches `35538`. -/
abbrev S12 : Finset ℕ := insert 11865 S11
theorem coverage_S12 : CoveredOn S12 35538 := extend (by decide) coverage_S11 (by norm_num)

/-- **THE LADDER LANDS ON `P - 3`.** Every `y` in `[3, 35538]` is a sum of distinct elements of the ladder set. -/
theorem coverage_35595 : CoveredOn S12 35538 := coverage_S12

/-- **The ladder set IS the proper-divisor set of 35595 and its total is `P`**, so the top `35538 = P - 3` is the
arithmetic ceiling: `2, 1, P-1, P-2` are the only gaps a subsum set with this total can have at the ends. -/
theorem ladder_exhausted : S12 = (35595 : ℕ).properDivisors ∧ ∑ d ∈ S12, d = 35541 := by native_decide

theorem S12_sub : S12 ⊆ (35595 : ℕ).properDivisors := by
  rw [ladder_exhausted.1]

/-- **THE LEAF'S COVERAGE PREMISE IS TRUE AT `b = 35595`, all the way to `P - 3`.** This is the carry-over c21-82 queued:
 the window is no longer bounded by the divisors of 315, it runs the length of `b`'s own divisor set. -/
theorem cov_35595 : ∀ y : ℤ, (3 : ℤ) ≤ y → y ≤ 35538 →
    ∃ s ⊆ (35595 : ℕ).properDivisors, ∑ d ∈ s, (d : ℤ) = y := by
  intro y h3 hy
  obtain ⟨s, hs, hsum⟩ := coverage_35595 y h3 hy
  exact ⟨s, Finset.Subset.trans hs S12_sub, hsum⟩

/-- **Density from coverage** (ladder66): on a covered range the leaf's density premise holds at any `g >= 2`, by
taking the subsum to be `k` itself. -/
theorem density_from_coverage {b : ℕ} {N g P : ℤ} (hg : (2 : ℤ) ≤ g)
    (hcov : ∀ y : ℤ, (3 : ℤ) ≤ y → y ≤ N →
      ∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = y) :
    ∀ k : ℤ, (3 : ℤ) ≤ k → k ≤ N → k < P →
      ∃ i : ℤ, (∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = i) ∧ k - g < i ∧ i ≤ k := by
  intro k h1 h2 _hP
  refine ⟨k, hcov k h1 h2, ?_, le_refl k⟩
  omega

/-- **The leaf's density premise at `b = 35595`, `L = 3`, `g >= 2`.** -/
theorem density_35595 {g : ℤ} (hg : (2 : ℤ) ≤ g) :
    ∀ k : ℤ, (3 : ℤ) ≤ k → k ≤ 35538 → k < 35541 →
      ∃ i : ℤ, (∃ s ⊆ (35595 : ℕ).properDivisors, ∑ d ∈ s, (d : ℤ) = i) ∧ k - g < i ∧ i ≤ k :=
  density_from_coverage hg cov_35595

/-- **The `ℤ` reading of the divisor sum** (abundant68): the tree states `hb2` over `ℤ`. -/
abbrev PZ (n : ℕ) : ℤ := ∑ d ∈ n.properDivisors, (d : ℤ)

theorem PZ_cast (n : ℕ) : PZ n = ((∑ d ∈ n.properDivisors, d : ℕ) : ℤ) := by
  rw [Nat.cast_sum]

theorem P_35595 : ∑ d ∈ (35595 : ℕ).properDivisors, d = 35541 := by native_decide

theorem PZ_35595 : PZ 35595 = (35541 : ℤ) := by
  rw [PZ_cast]
  exact_mod_cast P_35595

/-- **`hb2` at the p = 113 branch leaf:** 35595 is deficient by 54, so `2 <= b - P` holds with room. -/
theorem hb2_35595 : (2 : ℤ) ≤ (35595 : ℤ) - PZ 35595 := by
  rw [PZ_35595]
  norm_num

/-- **The size price** c21-64 fixed for the tree's own closure plan (`160 <= P`) is paid 222 times over here. -/
theorem size_35595 : (160 : ℤ) ≤ PZ 35595 := by
  rw [PZ_35595]
  norm_num

/-- **EVERY PREMISE THIS LANE HAS PRICED IS TRUE AT `b = 35595`:** `hb2` (deficient by 54), coverage on the whole
window `[3, P - 3]`, density on that window at `g = 2`, and the size price `160 <= P`. The tree cannot exclude its own
 p = 113 branch leaf on arithmetic; what is left there is the leaf's conclusion, not its hypotheses. -/
theorem leaf_35595_shape_holds :
    ((2 : ℤ) ≤ (35595 : ℤ) - PZ 35595) ∧
    (∀ y : ℤ, (3 : ℤ) ≤ y → y ≤ PZ 35595 - 3 →
      ∃ s ⊆ (35595 : ℕ).properDivisors, ∑ d ∈ s, (d : ℤ) = y) ∧
    (∀ k : ℤ, (3 : ℤ) ≤ k → k ≤ PZ 35595 - 3 → k < PZ 35595 →
      ∃ i : ℤ, (∃ s ⊆ (35595 : ℕ).properDivisors, ∑ d ∈ s, (d : ℤ) = i) ∧ k - 2 < i ∧ i ≤ k) ∧
    ((160 : ℤ) ≤ PZ 35595) := by
  refine ⟨hb2_35595, ?_, ?_, size_35595⟩
  · intro y h3 hy
    rw [PZ_35595] at hy
    exact cov_35595 y h3 (by omega)
  · intro k h3 hk hP
    rw [PZ_35595] at hk hP
    exact density_35595 (by norm_num : (2 : ℤ) ≤ 2) k h3 (by omega) (by omega)

/-- **Every element of the ladder set is 1 or at least 3.** (23 cases, computed.) -/
theorem S12_low : ∀ x ∈ S12, x = 1 ∨ (3 : ℕ) ≤ x := by native_decide

/-- **2 is not a subsum of the proper divisors of 35595.** The leaf is odd, so every divisor is odd, and a subsum equal
to 2 would be a sum of 1s, in a set that contains 1 exactly once. This is c21-61's `not_subsum_two` at the p = 113
 branch leaf, and it is what caps the coverage window from below. -/
theorem no_subsum_two : ¬ ∃ s ⊆ S12, ∑ d ∈ s, d = 2 := by
  rintro ⟨s, hs, hsum⟩
  have hlow : ∀ x ∈ s, x = 1 ∨ (3 : ℕ) ≤ x := fun x hx => S12_low x (hs hx)
  by_cases h1 : (1 : ℕ) ∈ s
  · have hcard : ∑ d ∈ s, d = ∑ d ∈ s.erase 1, d + 1 := (Finset.sum_erase_add _ _ h1).symm
    rw [hcard] at hsum
    by_cases hE : s.erase 1 = ∅
    · rw [hE, Finset.sum_empty] at hsum
      omega
    · obtain ⟨x, hx⟩ := Finset.nonempty_iff_ne_empty.mpr hE
      have hxs : x ∈ s := (Finset.mem_erase.mp hx).2
      have hx3 : (3 : ℕ) ≤ x := by
        rcases hlow x hxs with rfl | h
        · exact absurd rfl ((Finset.mem_erase.mp hx).1)
        exact h
      have hge : x ≤ ∑ d ∈ s.erase 1, d := Finset.single_le_sum (fun i _ => Nat.zero_le i) hx
      omega
  · by_cases hE : s = ∅
    · rw [hE, Finset.sum_empty] at hsum
      omega
    · obtain ⟨x, hx⟩ := Finset.nonempty_iff_ne_empty.mpr hE
      have hx3 : (3 : ℕ) ≤ x := by
        rcases hlow x hx with rfl | h
        · exact absurd hx h1
        exact h
      have hge : x ≤ ∑ d ∈ s, d := Finset.single_le_sum (fun i _ => Nat.zero_le i) hx
      omega

/-- **A gap at 2 forces a gap at `T - 2`.** Over a set whose total is `T`, a witness for `T - 2` leaves a complement
summing to 2. -/
theorem gap_from_two {D : Finset ℕ} {T : ℕ} (hT : (2 : ℕ) ≤ T) (hsum : ∑ d ∈ D, d = T)
    (h2 : ¬ ∃ t ⊆ D, ∑ d ∈ t, d = 2) :
    ¬ ∃ t ⊆ D, ∑ d ∈ t, d = T - 2 := by
  rintro ⟨t, ht, hsum2⟩
  have h : ∑ d ∈ D \ t, d + ∑ d ∈ t, d = ∑ d ∈ D, d := Finset.sum_sdiff ht
  rw [hsum2, hsum] at h
  exact h2 ⟨D \ t, Finset.sdiff_subset, by omega⟩

/-- **THE TOP IS EXACT.** `P - 2 = 35539` is not a subsum of the proper divisors of 35595, so no window `[3, P - 2]`
is covered. The ladder's `35538 = P - 3` is the largest coverage this `b` can ever be offered. -/
theorem gap_at_P2 : ¬ ∃ t ⊆ S12, ∑ d ∈ t, d = 35541 - 2 :=
  gap_from_two (by norm_num : (2 : ℕ) ≤ 35541) ladder_exhausted.2 no_subsum_two

/-- **THE WHOLE COVERAGE SHAPE AT THE BRANCH'S SMALLEST LEAF.** Coverage holds on `[3, P - 3]` and fails at `P - 2`,
so the leaf's window placement `L = 3` is exactly optimal at `b = 35595`. -/
theorem coverage_top_exact : CoveredOn S12 35538 ∧ ¬ ∃ t ⊆ S12, ∑ d ∈ t, d = 35541 - 2 :=
  ⟨coverage_35595, gap_at_P2⟩
-- ============================================================================
-- THE LEAF'S BRIEF, LINES 38-48, VERBATIM, AT b = 35595 (the p = 113 branch)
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

/-- **Brief lines 44-48, verbatim.** The leaf's L, g hypothesis at the pair (b, q). -/
def Line44 (b q : ℕ) : Prop :=
  ∀ L g : ℤ, (1 : ℤ) ≤ L → (1 : ℤ) ≤ g →
    (2 * g + 1) * (2 * L + 8 * g + 8) ≤ Pl b →
    (2 : ℤ) ≤ (b : ℤ) - Pl b →
    (∀ y : ℤ, L ≤ y → y ≤ Pl b - L → Rl b y) →
    (∀ k : ℤ, (0 : ℤ) ≤ k → k < Pl b → ∃ i : ℤ, Rl b i ∧ k - g < i ∧ i ≤ k) →
    El b q < L ∧ Gl b < L

/-- The leaf's P at b = 35595, in the brief's own language. -/
theorem Pl_35595 : Pl 35595 = (35541 : ℤ) := by
  show (∑ d ∈ (35595 : ℕ).properDivisors, (d : ℤ)) = _
  exact PZ_35595

/-- **The leaf's target E at b = 35595**, from the branch's closed form. -/
theorem El_113 (q : ℕ) (hq : q.Prime) (hqpd : ¬ (q ∣ 315 * 113)) :
    El 35595 q = (71136 : ℤ) - 54 * (q : ℤ) := by
  show EOf (35595 * q) = _
  rw [show (35595 : ℕ) * q = 315 * 113 * q from by rw [b_eq], E_113q q hq hqpd]

/-- **E at the surviving prime is 35550.** -/
theorem El_659 : El 35595 659 = (35550 : ℤ) := by
  rw [El_113 659 (by norm_num : Nat.Prime (659 : ℕ))
    (by norm_num : ¬ ((659 : ℕ) ∣ 315 * 113))]
  norm_num

/-- **The leaf's G at b = 35595 is 18**, the gcd of 71136 and 93870. -/
theorem Gl_35595 : Gl 35595 = (18 : ℤ) := by
  show (Nat.gcd (sigma 1 35595) (2 * 35595) : ℤ) = _
  exact_mod_cast (by native_decide : Nat.gcd (sigma 1 35595) (2 * 35595) = 18)

/-- **E SITS ABOVE P AT THE SURVIVING PRIME:** 35550 over 35541. This is why the leaf's L, g hypothesis cannot hold. -/
theorem E_gt_P : Pl 35595 + 3 ≤ El 35595 659 := by
  rw [Pl_35595, El_659]
  norm_num

/-- **THE BRIDGE.** The brief's line-42 premise at b = 35595 IS the arithmetic statement this lane's censuses run, so
sweep80's kernel-checked Nat results say what the brief says. -/
theorem line42_bridge (q : ℕ) (hq : q.Prime) (hqpd : ¬ (q ∣ 315 * 113)) (hbound : 54 * q ≤ 71136) :
    Line42 35595 q ↔ ¬ ∃ s ⊆ (35595 : ℕ).divisors, s.sum id = 71136 - 54 * q := by
  have hE : El 35595 q = (71136 : ℤ) - 54 * (q : ℤ) := El_113 q hq hqpd
  have hcast : ((71136 - 54 * q : ℕ) : ℤ) = (71136 : ℤ) - 54 * (q : ℤ) := Nat.cast_sub hbound
  constructor
  · intro h ⟨ s, hs, hsum ⟩
    exact h ⟨ s, hs, by
        rw [hE, ← Nat.cast_sum]
        rw [show (∑ d ∈ s, d) = 71136 - 54 * q from hsum]
        exact hcast ⟩
  · intro h ⟨ s, hs, hsum ⟩
    refine h ⟨ s, hs, ?_ ⟩
    rw [← Nat.cast_sum, hE] at hsum
    rw [← hcast] at hsum
    exact Int.ofNat_inj.mp hsum

/-- **THE LEAF'S LINE-42 PREMISE FAILS AT 32 OF THE 33 WINDOW PRIMES**, stated in the brief's integers. -/
theorem premise42_fails_on_the_window {q : ℕ} (hq : q ∈ W) (hnd : q ≠ 659) : ¬ Line42 35595 q := by
  obtain ⟨ h150, h346, hqp, hqpd46 ⟩ := mem_W hq
  have hqpd : ¬ (q ∣ 315 * 113) := fun hd => hqpd46 (by rw [b_eq]; exact hd)
  intro hA
  exact (line42_bridge q hqp hqpd (by omega)).mp hA (line42_throughout q hq hnd)

/-- **AND IT IS TRUE AT q = 659**, in the brief's integers: 35550 is not a sum of distinct divisors of 35595. -/
theorem premise42_true_at_659 : Line42 35595 659 :=
  (line42_bridge 659 (by norm_num : Nat.Prime (659 : ℕ))
    (by norm_num : ¬ ((659 : ℕ) ∣ 315 * 113)) (by norm_num : 54 * 659 ≤ 71136)).mpr leaf42_true_at_659

/-- **THE LEAF'S LINE-46 PREMISE (coverage) AT L = 3**, in the brief's language. -/
theorem cov_Pl : ∀ y : ℤ, (3 : ℤ) ≤ y → y ≤ Pl 35595 - 3 → Rl 35595 y := by
  intro y h3 hy
  rw [Pl_35595] at hy
  obtain ⟨ s, hs, hsum ⟩ := cov_35595 y h3 (by omega)
  exact ⟨ s, hs, hsum ⟩

theorem Rl_cov : ∀ y : ℤ, (3 : ℤ) ≤ y → y ≤ (35538 : ℤ) → Rl 35595 y := by
  intro y h3 hy
  obtain ⟨ s, hs, hsum ⟩ := cov_35595 y h3 hy
  exact ⟨ s, hs, hsum ⟩

theorem Rl_zero : Rl 35595 0 := ⟨ ∅, Finset.empty_subset _, by simp ⟩

theorem one_mem_pd : (1 : ℕ) ∈ (35595 : ℕ).properDivisors := by native_decide

theorem Rl_one : Rl 35595 1 := by
  refine ⟨ ({1} : Finset ℕ), ?_, by simp ⟩
  intro x hx
  rw [Finset.mem_singleton] at hx
  subst hx
  exact one_mem_pd

/-- **P - 1 = 35540 is a subsum:** the whole divisor ladder without the divisor 1. -/
theorem Rl_top : Rl 35595 35540 := by
  refine ⟨ S12 \ ({1} : Finset ℕ), Finset.Subset.trans Finset.sdiff_subset S12_sub, ?_ ⟩
  rw [← Nat.cast_sum]
  exact_mod_cast (by native_decide : ∑ d ∈ S12 \ ({1} : Finset ℕ), d = 35540)

/-- **THE LEAF'S LINE-47 PREMISE (density) AT g = 2, VERBATIM AND OVER THE WHOLE RANGE 0 <= k < P.** cover83 priced
the interior [3 , P-3]; the five endpoints 0, 1, 2, P-2, P-1 are met by the subsums 0, 1, 1, P-3, P-1. -/
theorem dens_Pl_g2 : ∀ k : ℤ, (0 : ℤ) ≤ k → k < Pl 35595 →
    ∃ i : ℤ, Rl 35595 i ∧ k - 2 < i ∧ i ≤ k := by
  rw [Pl_35595]
  intro k hk hP
  by_cases h3 : k ≤ 2
  · have hsmall : k = 0 ∨ k = 1 ∨ k = 2 := by omega
    rcases hsmall with rfl | rfl | rfl
    · exact ⟨ 0, Rl_zero, by omega, by omega ⟩
    · exact ⟨ 1, Rl_one, by omega, by omega ⟩
    · exact ⟨ 1, Rl_one, by omega, by omega ⟩
  · by_cases htop : k ≤ 35538
    · obtain ⟨ i, hi, h1, h2 ⟩ := density_35595 (by norm_num : (2 : ℤ) ≤ 2) k (by omega) (by omega) (by omega)
      exact ⟨ i, hi, h1, h2 ⟩
    · have hbig : k = 35539 ∨ k = 35540 := by omega
      rcases hbig with rfl | rfl
      · exact ⟨ 35538, Rl_cov 35538 (by norm_num) (by norm_num), by omega, by omega ⟩
      · exact ⟨ 35540, Rl_top, by omega, le_refl _ ⟩

theorem hb2_Pl : (2 : ℤ) ≤ (35595 : ℤ) - Pl 35595 := by
  show (2 : ℤ) ≤ (35595 : ℤ) - (∑ d ∈ (35595 : ℕ).properDivisors, (d : ℤ))
  exact hb2_35595

theorem hsize_Pl : (150 : ℤ) ≤ Pl 35595 := by
  rw [Pl_35595]
  norm_num

/-- **A LINE-44 HYPOTHESIS CANNOT HOLD WHERE THE LANE'S COVERAGE AND DENSITY ARE TRUE.** The leaf's L = 3, g = 2
instance asks for the size bound, for hb2, for coverage on [3 , P-3] and for density at g = 2 over all of [0 , P) --
exactly what this lane has proved -- and concludes E < 3. Any target at least P + 3 refutes it. -/
theorem line44_false_of_shape {b q : ℕ} (hsize : (150 : ℤ) ≤ Pl b) (hb2 : (2 : ℤ) ≤ (b : ℤ) - Pl b)
    (hcov : ∀ y : ℤ, (3 : ℤ) ≤ y → y ≤ Pl b - 3 → Rl b y)
    (hden : ∀ k : ℤ, (0 : ℤ) ≤ k → k < Pl b → ∃ i : ℤ, Rl b i ∧ k - 2 < i ∧ i ≤ k)
    (hE : Pl b + 3 ≤ El b q) : ¬ Line44 b q := by
  intro h
  have hsize3 : ((2 : ℤ) * 2 + 1) * ((2 : ℤ) * 3 + 8 * 2 + 8) ≤ Pl b := by
    norm_num
    exact hsize
  have hcon := h (3 : ℤ) (2 : ℤ) (by norm_num) (by norm_num) hsize3 hb2
    (show (∀ y : ℤ, (3 : ℤ) ≤ y → y ≤ Pl b - (3 : ℤ) → Rl b y) from hcov)
    (show (∀ k : ℤ, (0 : ℤ) ≤ k → k < Pl b → ∃ i : ℤ, Rl b i ∧ k - (2 : ℤ) < i ∧ i ≤ k) from hden)
  omega

/-- **THE LEAF'S LINE-44 HYPOTHESIS FAILS AT THE SURVIVING PRIME** q = 659, b = 35595. -/
theorem line44_false_at_659 : ¬ Line44 35595 659 :=
  line44_false_of_shape hsize_Pl hb2_Pl cov_Pl dens_Pl_g2 E_gt_P

/-- **THE WHOLE p = 113 BRANCH IS VACUOUS, IN THE BRIEF'S OWN LANGUAGE.** At each of the 184 window primes the leaf's
hypothesis set is unsatisfiable: line 42 fails at 32 of them, and at q = 659 line 42 is true while line 44 fails. -/
theorem branch113_vacuous :
    (∀ q ∈ W, q ≠ 659 → ¬ Line42 35595 q) ∧ Line42 35595 659 ∧ ¬ Line44 35595 659 :=
  ⟨ fun q hq hnd => premise42_fails_on_the_window hq hnd, premise42_true_at_659, line44_false_at_659 ⟩

end LaneVacua85

#print axioms LaneVacua85.branch113_vacuous
#print axioms LaneVacua85.line44_false_at_659
#print axioms LaneVacua85.premise42_true_at_659
#print axioms LaneVacua85.dens_Pl_g2
#print axioms LaneVacua85.Gl_35595
#print axioms LaneVacua85.line42_bridge
