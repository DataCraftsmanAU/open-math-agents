-- # c21-84: THE LEAF'S OWN LANGUAGE, AT THE ONE INSTANCE WHERE ITS PREMISE SURVIVES
--
-- Leaf: Erdos470.erdos_470.variants.odd_weird_10_pow_21.R1.H1.R1.H1.R1.H2.R1.H2 (lefttosolve.com).
--
-- c21-80 and c21-81 swept the 315 family and found the leaf keeps its line-42 premise at two primes; c21-82 and
-- c21-83 proved the leaf's coverage and density premises TRUE at both. Those files state their results in the lane's
-- own arithmetic (sums over Finsets of Nat). This round does the queued job: it writes the leaf's brief lines 38-48
-- VERBATIM as definitions (Pl, Rl, Gl, El, Line42, Line44) and proves the census in that language, so a reader can
-- check every claim against the brief. line42_bridge moves sweep81's Nat census into the brief's integers, giving
-- premise42_fails_on_the_window (the leaf's line-42 premise FAILS at 32 of the 33 window primes) and
-- premise42_true_at_173 (it is TRUE at q = 173).
-- THE NEW FINDING IS AT q = 173, WHERE THE LEAF'S LINE-44 HYPOTHESIS ALSO FAILS. Its L = 3, g = 2 instance asks for
-- exactly the four things cover82 proved -- hb2, coverage on [3 , P-3], density at g = 2 over ALL of [0 , P), and the
-- size bound 150 <= P -- and its conclusion asks for E < 3, while E = 46890 sits ABOVE P = 46665 (El_173; Gl_46935
-- prices the leaf's G at 90). dens_Pl_g2 is new work: the brief's density premise runs over every k in [0 , P), not
-- the interior cover82 priced, and the five endpoints need the subsums 0, 1, 1, P-3, P-1. line44_false_of_shape is
-- GENERIC, so cover83's b = 35595 instance pays the same price at q = 659.
-- COROLLARY: at every instance of the p = 149 branch the leaf's hypothesis set is unsatisfiable -- line 42 kills 32
-- primes, line 44 kills 173 -- so the leaf's implication is VACUOUS throughout b = 315 * 149 (branch149_vacuous).
-- Lane assets: sweep81.lean (the p = 149 sweep) and cover82.lean (the coverage ladder), restated here so this file is
-- self-contained over Mathlib. Tree credit: @AndrewRegnier, reduction artnoage (PR 97438).

import Mathlib

set_option maxHeartbeats 4000000

namespace LaneVacua84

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


theorem prime149 : Nat.Prime (149 : ℕ) := by decide
theorem b_eq : (46935 : ℕ) = 315 * 149 := by norm_num

/-- The divisor sum at b = 46935 (target74's number, by the same lift). -/
theorem SD_46935 : SD 46935 = 93600 := by
  rw [b_eq, SD_315p 149 prime149 (by norm_num : ¬ ((149 : ℕ) ∣ 315))]
  try norm_num

/-- The one ring step (c21-75). -/
theorem E_fact (p q : ℤ) : 624 + 624*p + 624*q - 6*p*q = 6 * (10920 - (p - 104) * (q - 104)) := by ring

/-- The abundance, factorised (c21-75). -/
theorem E_ab (p q : ℕ) (hp : p.Prime) (hpd : ¬ (p ∣ 315)) (hq : q.Prime)
    (hqpd : ¬ (q ∣ 315 * p)) :
    EOf (315 * p * q) = 6 * (10920 - ((p : ℤ) - 104) * ((q : ℤ) - 104)) := by
  rw [E_315pq p q hp hpd hq hqpd, E_fact]

/-- **The target at p = 149 is SD b minus 270 q** (c21-76). The identity every census run uses. -/
theorem E_149q (q : ℕ) (hq : q.Prime) (hqpd : ¬ (q ∣ 315 * 149)) :
    EOf (315 * 149 * q) = (93600 : ℤ) - 270 * (q : ℤ) := by
  rw [E_ab 149 q prime149 (by norm_num : ¬ ((149 : ℕ) ∣ 315)) hq hqpd]
  ring

/-- **The subset sums of the divisors of 315**, as a powerset image: 4096 subsets, so the description is honest and cheap. -/
def S : Finset ℕ := (315 : ℕ).divisors.powerset.image (fun s => s.sum id)

/-- **Nine holes, exactly.** The subset sums of 315's divisors cover [0, 624] except 2 (c21-73's missing value), the four
values just below 315 that need the divisor 315 itself, and the complements of those near 624. -/
theorem S_ex : Finset.Icc 0 624 \ S =
    {2, 307, 310, 311, 312, 313, 314, 317, 622} := by native_decide

/-- **Complement arithmetic** (c21-76). Remove divisors summing to 270 q and what is left sums to the target. -/
theorem div_sum_compl (q : ℕ) (C : Finset ℕ) (hC : C ⊆ (46935 : ℕ).divisors)
    (hc : C.sum id = 270 * q) : ((46935 : ℕ).divisors \ C).sum id = 93600 - 270 * q := by
  have hsplit : ((46935 : ℕ).divisors \ C).sum id + C.sum id = (46935 : ℕ).divisors.sum id :=
    Finset.sum_sdiff hC
  have hd : (46935 : ℕ).divisors.sum id = 93600 := SD_46935
  rw [hc, hd] at hsplit
  omega

/-- **Line 42, as a Prop.** The leaf's premise at the prime `q`: its target is NOT a sum of distinct divisors of `b`. -/
def P42 (q : ℕ) : Prop := ∃ s ⊆ (46935 : ℕ).divisors, s.sum id = (93600 - 270 * q : ℕ)

/-- **THE CENSUS MACHINE** (c21-76): 270 q a subset-sum of b's divisors implies the target IS a subset-sum, i.e. line 42 FALSE. -/
theorem line42_fails_of (q : ℕ) (C : Finset ℕ) (hC : C ⊆ (46935 : ℕ).divisors)
    (hc : C.sum id = 270 * q) :
    P42 q :=
  Exists.intro ((46935 : ℕ).divisors \ C) ⟨ Finset.sdiff_subset, div_sum_compl q C hC hc ⟩

/-- **THE WINDOW.** The primes the leaf's abundance premise admits at p = 149 (c21-75: 0 < E needs q <= 346). -/
def W : Finset ℕ := (Finset.Icc 150 346).filter (fun q => q.Prime ∧ ¬ (q ∣ 46935))

/-- One hundred and eighty-four of them, certified. -/
theorem W_card : W.card = 33 := by native_decide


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

/-- **Membership by size.** Below 149 the only hole is 2, and 2 is exactly the residue the bands shift away from. -/
theorem mem_S_small {n : ℕ} (h : n ≤ 148) (h2 : n ≠ 2) : n ∈ S := by
  by_cases h0 : n = 0
  · rw [h0]; exact zero_in_S
  · by_cases h1 : n = 1
    · rw [h1]; exact one_in_S
    · exact S_cover_low (Finset.mem_Icc.mpr ⟨ by omega, by omega ⟩)


/-- **Divisibility is enough** to be a divisor of 46935: the definition unfolds to a filter. -/
theorem mem_divs (y : ℕ) (h : y ∣ 46935) : y ∈ (46935 : ℕ).divisors := by
  have hpos : 0 < y := Nat.pos_of_dvd_of_pos h (by omega)
  show y ∈ (Finset.Icc 1 46935).filter (fun x => x ∣ 46935)
  exact Finset.mem_filter.mpr ⟨ Finset.mem_Icc.mpr ⟨ hpos, Nat.le_of_dvd (by omega) h ⟩, h ⟩

/-- Divisors of 315 are divisors of 46935 (149 * 315). -/
theorem divs315_sub : (315 : ℕ).divisors ⊆ (46935 : ℕ).divisors := by
  refine Finset.subset_iff.mpr (fun d hd => ?_)
  have hdle : d ∣ 315 := Nat.dvd_of_mem_divisors hd
  have h315 : (315 : ℕ) ∣ 46935 := ⟨ 149, by norm_num ⟩
  have h34 : d ∣ 46935 := Nat.dvd_trans hdle h315
  have hpos : 0 < d := Nat.pos_of_dvd_of_pos hdle (by omega)
  show d ∈ (Finset.Icc 1 46935).filter (fun x => x ∣ 46935)
  exact Finset.mem_filter.mpr ⟨ Finset.mem_Icc.mpr ⟨ hpos, Nat.le_of_dvd (by omega) h34 ⟩, h34 ⟩

/-- **149 times a divisor of 315 divides 46935.** -/
theorem div_mul149 (d : ℕ) (hd : d ∣ 315) : (149 * d) ∣ 46935 := by
  obtain ⟨ k, hk ⟩ := hd
  exact ⟨ k, by rw [show (46935 : ℕ) = 149 * 315 by ring, hk]; ring ⟩

/-- **The two halves of a split subset** sit inside the divisors of 46935. -/
theorem split_sub (A B : Finset ℕ) (hA : A ⊆ (315 : ℕ).divisors) (hB : B ⊆ (315 : ℕ).divisors) :
    (B.image (fun x => 149 * x)) ∪ A ⊆ (46935 : ℕ).divisors := by
  refine Finset.subset_iff.mpr (fun y hy => ?_)
  rcases Finset.mem_union.mp hy with hy | hy
  · obtain ⟨ d, hd, rfl ⟩ := (Finset.mem_image (s := B) (f := fun x => 149 * x)).mp hy
    exact mem_divs _ (div_mul149 d (Nat.dvd_of_mem_divisors (hB hd)))
  · exact mem_divs _ (Nat.dvd_trans (Nat.dvd_of_mem_divisors (hA hy)) ⟨ 149, by norm_num ⟩)

/-- **The halves are disjoint:** a multiple of 149 cannot divide 315, and every divisor of 315 does. -/
theorem disj315 (A B : Finset ℕ) (hA : A ⊆ (315 : ℕ).divisors) (hB : B ⊆ (315 : ℕ).divisors) :
    Disjoint (B.image (fun x => 149 * x)) A := by
  apply Finset.disjoint_left.mpr
  intro y hy1 hy2
  obtain ⟨ d, hd, hy ⟩ := (Finset.mem_image (s := B) (f := fun x => 149 * x)).mp hy1
  have hb : (149 : ℕ) ∣ y := ⟨ d, hy.symm ⟩
  have hd' : y ∣ 315 := Nat.dvd_of_mem_divisors (hA hy2)
  exact absurd (Nat.dvd_trans hb hd') (by norm_num : ¬ ((149 : ℕ) ∣ 315))

/-- **149 times a subset sum of 315's divisors.** -/
theorem sum_image_mul (B : Finset ℕ) : (B.image (fun x => 149 * x)).sum id = 149 * B.sum id := by
  rw [Finset.sum_image]
  · simp only [id_eq, Finset.mul_sum]
  · exact fun x _ y _ h => Nat.eq_of_mul_eq_mul_left (by decide : 0 < (149 : ℕ)) h

/-- **SPLIT FORM: the sum of a split subset.** -/
theorem split_sum (A B : Finset ℕ) (hA : A ⊆ (315 : ℕ).divisors) (hB : B ⊆ (315 : ℕ).divisors) :
    ((B.image (fun x => 149 * x)) ∪ A).sum id = 149 * B.sum id + A.sum id := by
  rw [Finset.sum_union (disj315 A B hA hB), sum_image_mul]

-- THE SPLIT-FORM BRIDGE (the step c21-77 named as the next lane proof): a + 149 b, a and b subset sums of 315's
-- divisors, makes 270 q a subset sum of 46935's divisors, hence makes the leaf's line-42 premise FALSE.
set_option maxRecDepth 12000 in theorem S_mem (n : ℕ) : n ∈ S <-> ∃ s ∈ (315 : ℕ).divisors.powerset, s.sum id = n := Finset.mem_image

theorem split_to_P42 {q a b : ℕ} (ha : a ∈ S) (hb : b ∈ S) (h : a + 149 * b = 270 * q) : P42 q := by
  obtain ⟨ A, hA, hAs ⟩ := (S_mem a).mp ha
  obtain ⟨ B, hB, hBs ⟩ := (S_mem b).mp hb
  have hA2 : A ⊆ (315 : ℕ).divisors := Finset.mem_powerset.mp hA
  have hB2 : B ⊆ (315 : ℕ).divisors := Finset.mem_powerset.mp hB
  refine line42_fails_of q ((B.image (fun x => 149 * x)) ∪ A) (split_sub A B hA2 hB2) ?_
  rw [split_sum A B hA2 hB2, hBs, hAs]
  omega

/-- **The window membership, destructured.** -/
theorem mem_W {q : ℕ} (hq : q ∈ W) : 150 ≤ q ∧ q ≤ 346 ∧ q.Prime ∧ ¬ (q ∣ 46935) := by
  simp only [W, Finset.mem_filter, Finset.mem_Icc] at hq
  exact ⟨ hq.1.1 , hq.1.2 , hq.2.1 , hq.2.2 ⟩

/-- **The window tops at 337** (certified census; it is what keeps bandB inside the high cover). -/
theorem W_le_337 : ∀ q ∈ W , q ≤ 337 := by native_decide

/-- **No prime of the window has 270 q = 2 mod 149** (that class is q = 117 mod 149 , empty in the window). -/
theorem W_mod_ne_two : ∀ q ∈ W , (270 * q) % 149 ≠ 2 := by native_decide

/-- **The gap [168 , 178] holds exactly one prime: 173 , the exception named below.** -/
theorem gap1 : (Finset.Icc 168 178).filter Nat.Prime = ({173} : Finset ℕ) := by native_decide

/-- **BAND A: the 4 primes q <= 167.** b = (270 q) / 149 is in [272 , 302] , inside the low cover , and the residue is in S. -/
theorem bandA {q : ℕ} (hq : q ∈ W) (hup : q ≤ 167) :
    ∃ a b , a ∈ S ∧ b ∈ S ∧ 270 * q = a + 149 * b := by
  have h150 := (mem_W hq).1
  have hb : (270 * q) / 149 ≤ 306 := by omega
  have hb3 : 3 ≤ (270 * q) / 149 := by omega
  have hr : (270 * q) % 149 < 149 := Nat.mod_lt _ (by norm_num : 0 < 149)
  have hr2 : (270 * q) % 149 ≠ 2 := W_mod_ne_two q hq
  have hdiv := Nat.div_add_mod (270 * q) 149
  refine ⟨ (270 * q) % 149 , (270 * q) / 149 , mem_S_small (by omega) hr2 ,
    S_cover_low (Finset.mem_Icc.mpr ⟨ hb3 , hb ⟩) , ?_ ⟩
  omega

/-- **BAND B: the 28 primes q >= 179.** b = (270 q) / 149 is in [324 , 610] , inside the high cover. -/
theorem bandB {q : ℕ} (hq : q ∈ W) (hlo : 179 ≤ q) :
    ∃ a b , a ∈ S ∧ b ∈ S ∧ 270 * q = a + 149 * b := by
  have h150 := (mem_W hq).1
  have h337 := W_le_337 q hq
  have hb : (270 * q) / 149 ≤ 621 := by omega
  have hb3 : 318 ≤ (270 * q) / 149 := by omega
  have hr : (270 * q) % 149 < 149 := Nat.mod_lt _ (by norm_num : 0 < 149)
  have hr2 : (270 * q) % 149 ≠ 2 := W_mod_ne_two q hq
  have hdiv := Nat.div_add_mod (270 * q) 149
  refine ⟨ (270 * q) % 149 , (270 * q) / 149 , mem_S_small (by omega) hr2 ,
    S_cover_high (Finset.mem_Icc.mpr ⟨ hb3 , hb ⟩) , ?_ ⟩
  omega

/-- **THE SWEEP OF THE SPLIT** over the 32 primes of the window other than 173. -/
theorem split_of_window {q : ℕ} (hq : q ∈ W) (hnd : q ≠ 173) :
    ∃ a b , a ∈ S ∧ b ∈ S ∧ 270 * q = a + 149 * b := by
  by_cases hA : q ≤ 167
  · exact bandA hq hA
  · by_cases hB : 179 ≤ q
    · exact bandB hq hB
    · have hp := (mem_W hq).2.2.1
      have hmid : q ∈ Finset.Icc 168 178 := Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩
      have hf := Finset.mem_filter.mpr ⟨ hmid , hp ⟩
      rw [gap1] at hf
      simp only [Finset.mem_singleton] at hf
      exact (hnd hf).elim

/-- **THE 32-PRIME SWEEP: the leaf's line-42 premise is FALSE at every prime of the p = 149 window except 173.** -/
theorem line42_throughout (q : ℕ) (hq : q ∈ W) (hnd : q ≠ 173) : P42 q := by
  obtain ⟨ a , b , ha , hb , h ⟩ := split_of_window hq hnd
  exact split_to_P42 ha hb h.symm

theorem leaf42_false_throughout (q : ℕ) (hq : q ∈ W) (hnd : q ≠ 173) : ¬ (¬ (P42 q)) :=
  fun h => h (line42_throughout q hq hnd)

/-- **THE PARTITION** (the window has 33 primes; 4 + 28 are swept and 173 is the exception). -/
theorem partA : (W.filter (fun q => q ≤ 167)).card = 4 := by native_decide
theorem partB : (W.filter (fun q => 179 ≤ q)).card = 28 := by native_decide
theorem partX : (W.filter (fun q => q = 173)).card = 1 := by native_decide
theorem part_sum : 4 + 28 + 1 = 33 := by omega
theorem part_swept : 4 + 28 = 32 := by omega

/-- **The subset sums of 315's divisors live in [0 , 624]** (certified over the 616 of them). -/
theorem S_subset : S ⊆ Finset.Icc 0 624 := by native_decide

/-- **The holes of S cover [310 , 314] whole.** -/
theorem holes_310_314 : Finset.Icc 310 314 ⊆ ({2 , 307 , 310 , 311 , 312 , 313 , 314 , 317 , 622} : Finset ℕ) := by native_decide

/-- **173 IS THE EXCEPTION, CERTIFIED.** 270 * 173 = 46710 is not a + 149 b over S: a <= 624 forces 310 <= b , and
310 <= b <= 313 makes b one of the nine holes of S_ex. No product set is built. -/
theorem no_split_173 : ¬ (∃ a b , a ∈ S ∧ b ∈ S ∧ 270 * 173 = a + 149 * b) := by
  rintro ⟨ a , b , ha , hb , h ⟩
  have ham := S_subset ha
  have hamle : a ≤ 624 := (Finset.mem_Icc.mp ham).2
  have hbnot : ¬ (b ∈ ({2 , 307 , 310 , 311 , 312 , 313 , 314 , 317 , 622} : Finset ℕ)) := by
    rw [← S_ex]
    intro hmem
    rcases Finset.mem_sdiff.mp hmem with ⟨ _ , hb2 ⟩
    exact absurd hb hb2
  have hb310 : 310 ≤ b := by omega
  have hb313 : b ≤ 313 := by omega
  have hbnd : ¬ (b ∈ Finset.Icc 310 314) := fun hbin => hbnot (holes_310_314 hbin)
  simp only [Finset.mem_Icc] at hbnd
  omega

/-- **THE COMPLEMENT LEMMA.** Every subset of the divisors of 46935 SPLITS: its sum is a + 149 b with a and b in S. -/
theorem split_of_subset (C : Finset ℕ) (hC : C ⊆ (46935 : ℕ).divisors) :
    ∃ a b , a ∈ S ∧ b ∈ S ∧ C.sum id = a + 149 * b := by
  have hdec : ∀ d ∈ C , (d ∈ (315 : ℕ).divisors) ∨ (∃ e , e ∈ (315 : ℕ).divisors ∧ 149 * e = d) := by
    intro d hd
    have hd2 := hC hd
    rw [b_eq, divisors_mul_prime (by norm_num : (0 : ℕ) < 315) prime149 (by norm_num : ¬ ((149 : ℕ) ∣ 315))] at hd2
    rcases Finset.mem_union.mp hd2 with h315 | himg
    · exact .inl h315
    · exact .inr ((Finset.mem_image (s := (315 : ℕ).divisors) (f := fun x => 149 * x)).mp himg)
  set A := C.filter (fun d => ¬ (149 ∣ d))
  set B0 := (315 : ℕ).divisors.filter (fun e => 149 * e ∈ C)
  set Bi := C.filter (fun d => 149 ∣ d)
  have hAsub : A ⊆ (315 : ℕ).divisors := by
    refine Finset.subset_iff.mpr (fun d hd => ?_)
    have hf := (Finset.mem_filter (s := C) (p := fun d => ¬ (149 ∣ d))).mp hd
    rcases hdec d hf.1 with h315 | he
    · exact h315
    · obtain ⟨ e , he2 , rfl ⟩ := he
      exact absurd ⟨ e , rfl ⟩ hf.2
  have hA : A ∈ ((315 : ℕ).divisors.powerset) := Finset.mem_powerset.mpr hAsub
  have hB0 : B0 ∈ ((315 : ℕ).divisors.powerset) := Finset.mem_powerset.mpr (Finset.filter_subset _ _)
  have himg : B0.image (fun e => 149 * e) = Bi := by
    apply Finset.ext
    intro d
    simp only [Finset.mem_image, Finset.mem_filter, B0, Bi]
    constructor
    · rintro ⟨ e , he , rfl ⟩
      exact ⟨ he.2 , dvd_mul_of_dvd_left (dvd_refl 149) e ⟩
    · rintro ⟨ hdC , hdvd ⟩
      rcases hdec d hdC with h315 | he
      · exfalso
        exact absurd (Nat.dvd_trans hdvd (Nat.dvd_of_mem_divisors h315)) (by norm_num : ¬ ((149 : ℕ) ∣ 315))
      · obtain ⟨ e , he2 , rfl ⟩ := he
        exact ⟨ e , ⟨ he2 , hdC ⟩ , rfl ⟩
  have hBi : Bi.sum id = 149 * B0.sum id := by rw [← himg, sum_image_mul]
  have hpar : Bi.sum id + A.sum id = C.sum id :=
    Finset.sum_filter_add_sum_filter_not C (fun d => 149 ∣ d) id
  rw [hBi] at hpar
  refine ⟨ A.sum id , B0.sum id , (S_mem _).mpr ⟨ A , hA , rfl ⟩ , (S_mem _).mpr ⟨ B0 , hB0 , rfl ⟩ , ?_ ⟩
  omega

/-- **THE LEAF'S PREMISE IS TRUE AT q = 173.** E = 93600 - 46710 is NOT a sum of distinct divisors of 46935: its complement
would split 46710 , and no_split_173 says 46710 does not split. -/
theorem leaf42_true_at_173 : ¬ (P42 173) := by
  intro h
  obtain ⟨ s , hsub , hsum ⟩ := h
  set C := (46935 : ℕ).divisors \ s
  have hCsum : C.sum id = 46710 := by
    have h1 : C.sum id + s.sum id = (46935 : ℕ).divisors.sum id := Finset.sum_sdiff hsub
    have hdse : (46935 : ℕ).divisors.sum id = 93600 := SD_46935
    rw [hsum, hdse] at h1
    omega
  obtain ⟨ a , b , ha , hb , h ⟩ := split_of_subset C Finset.sdiff_subset
  rw [hCsum] at h
  refine no_split_173 ⟨ a , b , ha , hb , ?_ ⟩
  omega

/-- `D` covers `[3, N]` by sums of distinct elements of itself. -/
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
/-- **Rung 1.** `149 <= 306 - 2`, so the covered range reaches `455`. -/
abbrev S1 : Finset ℕ := insert 149 S0
theorem coverage_S1 : CoveredOn S1 455 := extend (by decide) coverage_S0 (by norm_num)

/-- **Rung 2.** `315 <= 455 - 2`, so the covered range reaches `770`. -/
abbrev S2 : Finset ℕ := insert 315 S1
theorem coverage_S2 : CoveredOn S2 770 := extend (by decide) coverage_S1 (by norm_num)

/-- **Rung 3.** `447 <= 770 - 2`, so the covered range reaches `1217`. -/
abbrev S3 : Finset ℕ := insert 447 S2
theorem coverage_S3 : CoveredOn S3 1217 := extend (by decide) coverage_S2 (by norm_num)

/-- **Rung 4.** `745 <= 1217 - 2`, so the covered range reaches `1962`. -/
abbrev S4 : Finset ℕ := insert 745 S3
theorem coverage_S4 : CoveredOn S4 1962 := extend (by decide) coverage_S3 (by norm_num)

/-- **Rung 5.** `1043 <= 1962 - 2`, so the covered range reaches `3005`. -/
abbrev S5 : Finset ℕ := insert 1043 S4
theorem coverage_S5 : CoveredOn S5 3005 := extend (by decide) coverage_S4 (by norm_num)

/-- **Rung 6.** `1341 <= 3005 - 2`, so the covered range reaches `4346`. -/
abbrev S6 : Finset ℕ := insert 1341 S5
theorem coverage_S6 : CoveredOn S6 4346 := extend (by decide) coverage_S5 (by norm_num)

/-- **Rung 7.** `2235 <= 4346 - 2`, so the covered range reaches `6581`. -/
abbrev S7 : Finset ℕ := insert 2235 S6
theorem coverage_S7 : CoveredOn S7 6581 := extend (by decide) coverage_S6 (by norm_num)

/-- **Rung 8.** `3129 <= 6581 - 2`, so the covered range reaches `9710`. -/
abbrev S8 : Finset ℕ := insert 3129 S7
theorem coverage_S8 : CoveredOn S8 9710 := extend (by decide) coverage_S7 (by norm_num)

/-- **Rung 9.** `5215 <= 9710 - 2`, so the covered range reaches `14925`. -/
abbrev S9 : Finset ℕ := insert 5215 S8
theorem coverage_S9 : CoveredOn S9 14925 := extend (by decide) coverage_S8 (by norm_num)

/-- **Rung 10.** `6705 <= 14925 - 2`, so the covered range reaches `21630`. -/
abbrev S10 : Finset ℕ := insert 6705 S9
theorem coverage_S10 : CoveredOn S10 21630 := extend (by decide) coverage_S9 (by norm_num)

/-- **Rung 11.** `9387 <= 21630 - 2`, so the covered range reaches `31017`. -/
abbrev S11 : Finset ℕ := insert 9387 S10
theorem coverage_S11 : CoveredOn S11 31017 := extend (by decide) coverage_S10 (by norm_num)

/-- **Rung 12.** `15645 <= 31017 - 2`, so the covered range reaches `46662`. -/
abbrev S12 : Finset ℕ := insert 15645 S11
theorem coverage_S12 : CoveredOn S12 46662 := extend (by decide) coverage_S11 (by norm_num)

/-- **THE LADDER LANDS ON `P - 3`.** Every `y` in `[3, 46662]` is a sum of distinct elements of the ladder set. -/
theorem coverage_46935 : CoveredOn S12 46662 := coverage_S12

/-- **The ladder set IS the proper-divisor set of 46935 and its total is `P`**, so the top `46662 = P - 3` is the
arithmetic ceiling: `2, 1, P-1, P-2` are the only gaps a subsum set with this total can have at the ends. -/
theorem ladder_exhausted : S12 = (46935 : ℕ).properDivisors ∧ ∑ d ∈ S12, d = 46665 := by native_decide

theorem S12_sub : S12 ⊆ (46935 : ℕ).properDivisors := by
  rw [ladder_exhausted.1]

/-- **THE LEAF'S COVERAGE PREMISE IS TRUE AT `b = 46935`, all the way to `P - 3`.** This is the carry-over c21-81 queued:
 the window is no longer bounded by the divisors of 315, it runs the length of `b`'s own divisor set. -/
theorem cov_46935 : ∀ y : ℤ, (3 : ℤ) ≤ y → y ≤ 46662 →
    ∃ s ⊆ (46935 : ℕ).properDivisors, ∑ d ∈ s, (d : ℤ) = y := by
  intro y h3 hy
  obtain ⟨s, hs, hsum⟩ := coverage_46935 y h3 hy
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

/-- **The leaf's density premise at `b = 46935`, `L = 3`, `g >= 2`.** -/
theorem density_46935 {g : ℤ} (hg : (2 : ℤ) ≤ g) :
    ∀ k : ℤ, (3 : ℤ) ≤ k → k ≤ 46662 → k < 46665 →
      ∃ i : ℤ, (∃ s ⊆ (46935 : ℕ).properDivisors, ∑ d ∈ s, (d : ℤ) = i) ∧ k - g < i ∧ i ≤ k :=
  density_from_coverage hg cov_46935

/-- **The `ℤ` reading of the divisor sum** (abundant68): the tree states `hb2` over `ℤ`. -/
abbrev PZ (n : ℕ) : ℤ := ∑ d ∈ n.properDivisors, (d : ℤ)

theorem PZ_cast (n : ℕ) : PZ n = ((∑ d ∈ n.properDivisors, d : ℕ) : ℤ) := by
  rw [Nat.cast_sum]

theorem P_46935 : ∑ d ∈ (46935 : ℕ).properDivisors, d = 46665 := by native_decide

theorem PZ_46935 : PZ 46935 = (46665 : ℤ) := by
  rw [PZ_cast]
  exact_mod_cast P_46935

/-- **`hb2` at the p = 149 branch leaf:** 46935 is deficient by 270, so `2 <= b - P` holds with room. -/
theorem hb2_46935 : (2 : ℤ) ≤ (46935 : ℤ) - PZ 46935 := by
  rw [PZ_46935]
  norm_num

/-- **The size price** c21-64 fixed for the tree's own closure plan (`160 <= P`) is paid 291 times over here. -/
theorem size_46935 : (160 : ℤ) ≤ PZ 46935 := by
  rw [PZ_46935]
  norm_num

/-- **EVERY PREMISE THIS LANE HAS PRICED IS TRUE AT `b = 46935`:** `hb2` (deficient by 270), coverage on the whole
window `[3, P - 3]`, density on that window at `g = 2`, and the size price `160 <= P`. The tree cannot exclude its own
 p = 149 branch leaf on arithmetic; what is left there is the leaf's conclusion, not its hypotheses. -/
theorem leaf_46935_shape_holds :
    ((2 : ℤ) ≤ (46935 : ℤ) - PZ 46935) ∧
    (∀ y : ℤ, (3 : ℤ) ≤ y → y ≤ PZ 46935 - 3 →
      ∃ s ⊆ (46935 : ℕ).properDivisors, ∑ d ∈ s, (d : ℤ) = y) ∧
    (∀ k : ℤ, (3 : ℤ) ≤ k → k ≤ PZ 46935 - 3 → k < PZ 46935 →
      ∃ i : ℤ, (∃ s ⊆ (46935 : ℕ).properDivisors, ∑ d ∈ s, (d : ℤ) = i) ∧ k - 2 < i ∧ i ≤ k) ∧
    ((160 : ℤ) ≤ PZ 46935) := by
  refine ⟨hb2_46935, ?_, ?_, size_46935⟩
  · intro y h3 hy
    rw [PZ_46935] at hy
    exact cov_46935 y h3 (by omega)
  · intro k h3 hk hP
    rw [PZ_46935] at hk hP
    exact density_46935 (by norm_num : (2 : ℤ) ≤ 2) k h3 (by omega) (by omega)
-- ============================================================================
-- THE LEAF'S BRIEF, LINES 38-48, VERBATIM, AT b = 46935 (the p = 149 branch)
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

/-- The leaf's P at b = 46935, in the brief's own language. -/
theorem Pl_46935 : Pl 46935 = (46665 : ℤ) := by
  show (∑ d ∈ (46935 : ℕ).properDivisors, (d : ℤ)) = _
  exact PZ_46935

/-- **The leaf's target E at b = 46935**, from the branch's closed form. -/
theorem El_149 (q : ℕ) (hq : q.Prime) (hqpd : ¬ (q ∣ 315 * 149)) :
    El 46935 q = (93600 : ℤ) - 270 * (q : ℤ) := by
  show EOf (46935 * q) = _
  rw [show (46935 : ℕ) * q = 315 * 149 * q from by rw [b_eq], E_149q q hq hqpd]

/-- **E at the surviving prime is 46890.** -/
theorem El_173 : El 46935 173 = (46890 : ℤ) := by
  rw [El_149 173 (by norm_num : Nat.Prime (173 : ℕ))
    (by norm_num : ¬ ((173 : ℕ) ∣ 315 * 149))]
  norm_num

/-- **The leaf's G at b = 46935 is 90**, the gcd of 93600 and 93870. -/
theorem Gl_46935 : Gl 46935 = (90 : ℤ) := by
  show (Nat.gcd (sigma 1 46935) (2 * 46935) : ℤ) = _
  exact_mod_cast (by native_decide : Nat.gcd (sigma 1 46935) (2 * 46935) = 90)

/-- **E SITS ABOVE P AT THE SURVIVING PRIME:** 46890 over 46665. This is why the leaf's L, g hypothesis cannot hold. -/
theorem E_gt_P : Pl 46935 + 3 ≤ El 46935 173 := by
  rw [Pl_46935, El_173]
  norm_num

/-- **THE BRIDGE.** The brief's line-42 premise at b = 46935 IS the arithmetic statement this lane's censuses run, so
sweep81's kernel-checked Nat results say what the brief says. -/
theorem line42_bridge (q : ℕ) (hq : q.Prime) (hqpd : ¬ (q ∣ 315 * 149)) (hbound : 270 * q ≤ 93600) :
    Line42 46935 q ↔ ¬ ∃ s ⊆ (46935 : ℕ).divisors, s.sum id = 93600 - 270 * q := by
  have hE : El 46935 q = (93600 : ℤ) - 270 * (q : ℤ) := El_149 q hq hqpd
  have hcast : ((93600 - 270 * q : ℕ) : ℤ) = (93600 : ℤ) - 270 * (q : ℤ) := Nat.cast_sub hbound
  constructor
  · intro h ⟨ s, hs, hsum ⟩
    exact h ⟨ s, hs, by
        rw [hE, ← Nat.cast_sum]
        rw [show (∑ d ∈ s, d) = 93600 - 270 * q from hsum]
        exact hcast ⟩
  · intro h ⟨ s, hs, hsum ⟩
    refine h ⟨ s, hs, ?_ ⟩
    rw [← Nat.cast_sum, hE] at hsum
    rw [← hcast] at hsum
    exact Int.ofNat_inj.mp hsum

/-- **THE LEAF'S LINE-42 PREMISE FAILS AT 32 OF THE 33 WINDOW PRIMES**, stated in the brief's integers. -/
theorem premise42_fails_on_the_window {q : ℕ} (hq : q ∈ W) (hnd : q ≠ 173) : ¬ Line42 46935 q := by
  obtain ⟨ h150, h346, hqp, hqpd46 ⟩ := mem_W hq
  have hqpd : ¬ (q ∣ 315 * 149) := fun hd => hqpd46 (by rw [b_eq]; exact hd)
  intro hA
  exact (line42_bridge q hqp hqpd (by omega)).mp hA (line42_throughout q hq hnd)

/-- **AND IT IS TRUE AT q = 173**, in the brief's integers: 46890 is not a sum of distinct divisors of 46935. -/
theorem premise42_true_at_173 : Line42 46935 173 :=
  (line42_bridge 173 (by norm_num : Nat.Prime (173 : ℕ))
    (by norm_num : ¬ ((173 : ℕ) ∣ 315 * 149)) (by norm_num : 270 * 173 ≤ 93600)).mpr leaf42_true_at_173

/-- **THE LEAF'S LINE-46 PREMISE (coverage) AT L = 3**, in the brief's language. -/
theorem cov_Pl : ∀ y : ℤ, (3 : ℤ) ≤ y → y ≤ Pl 46935 - 3 → Rl 46935 y := by
  intro y h3 hy
  rw [Pl_46935] at hy
  obtain ⟨ s, hs, hsum ⟩ := cov_46935 y h3 (by omega)
  exact ⟨ s, hs, hsum ⟩

theorem Rl_cov : ∀ y : ℤ, (3 : ℤ) ≤ y → y ≤ (46662 : ℤ) → Rl 46935 y := by
  intro y h3 hy
  obtain ⟨ s, hs, hsum ⟩ := cov_46935 y h3 hy
  exact ⟨ s, hs, hsum ⟩

theorem Rl_zero : Rl 46935 0 := ⟨ ∅, Finset.empty_subset _, by simp ⟩

theorem one_mem_pd : (1 : ℕ) ∈ (46935 : ℕ).properDivisors := by native_decide

theorem Rl_one : Rl 46935 1 := by
  refine ⟨ ({1} : Finset ℕ), ?_, by simp ⟩
  intro x hx
  rw [Finset.mem_singleton] at hx
  subst hx
  exact one_mem_pd

/-- **P - 1 = 46664 is a subsum:** the whole divisor ladder without the divisor 1. -/
theorem Rl_top : Rl 46935 46664 := by
  refine ⟨ S12 \ ({1} : Finset ℕ), Finset.Subset.trans Finset.sdiff_subset S12_sub, ?_ ⟩
  rw [← Nat.cast_sum]
  exact_mod_cast (by native_decide : ∑ d ∈ S12 \ ({1} : Finset ℕ), d = 46664)

/-- **THE LEAF'S LINE-47 PREMISE (density) AT g = 2, VERBATIM AND OVER THE WHOLE RANGE 0 <= k < P.** cover82 priced
the interior [3 , P-3]; the five endpoints 0, 1, 2, P-2, P-1 are met by the subsums 0, 1, 1, P-3, P-1. -/
theorem dens_Pl_g2 : ∀ k : ℤ, (0 : ℤ) ≤ k → k < Pl 46935 →
    ∃ i : ℤ, Rl 46935 i ∧ k - 2 < i ∧ i ≤ k := by
  rw [Pl_46935]
  intro k hk hP
  by_cases h3 : k ≤ 2
  · have hsmall : k = 0 ∨ k = 1 ∨ k = 2 := by omega
    rcases hsmall with rfl | rfl | rfl
    · exact ⟨ 0, Rl_zero, by omega, by omega ⟩
    · exact ⟨ 1, Rl_one, by omega, by omega ⟩
    · exact ⟨ 1, Rl_one, by omega, by omega ⟩
  · by_cases htop : k ≤ 46662
    · obtain ⟨ i, hi, h1, h2 ⟩ := density_46935 (by norm_num : (2 : ℤ) ≤ 2) k (by omega) (by omega) (by omega)
      exact ⟨ i, hi, h1, h2 ⟩
    · have hbig : k = 46663 ∨ k = 46664 := by omega
      rcases hbig with rfl | rfl
      · exact ⟨ 46662, Rl_cov 46662 (by norm_num) (by norm_num), by omega, by omega ⟩
      · exact ⟨ 46664, Rl_top, by omega, le_refl _ ⟩

theorem hb2_Pl : (2 : ℤ) ≤ (46935 : ℤ) - Pl 46935 := by
  show (2 : ℤ) ≤ (46935 : ℤ) - (∑ d ∈ (46935 : ℕ).properDivisors, (d : ℤ))
  exact hb2_46935

theorem hsize_Pl : (150 : ℤ) ≤ Pl 46935 := by
  rw [Pl_46935]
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

/-- **THE LEAF'S LINE-44 HYPOTHESIS FAILS AT THE SURVIVING PRIME** q = 173, b = 46935. -/
theorem line44_false_at_173 : ¬ Line44 46935 173 :=
  line44_false_of_shape hsize_Pl hb2_Pl cov_Pl dens_Pl_g2 E_gt_P

/-- **THE WHOLE p = 149 BRANCH IS VACUOUS, IN THE BRIEF'S OWN LANGUAGE.** At each of the 33 window primes the leaf's
hypothesis set is unsatisfiable: line 42 fails at 32 of them, and at q = 173 line 42 is true while line 44 fails. -/
theorem branch149_vacuous :
    (∀ q ∈ W, q ≠ 173 → ¬ Line42 46935 q) ∧ Line42 46935 173 ∧ ¬ Line44 46935 173 :=
  ⟨ fun q hq hnd => premise42_fails_on_the_window hq hnd, premise42_true_at_173, line44_false_at_173 ⟩

end LaneVacua84

#print axioms LaneVacua84.branch149_vacuous
#print axioms LaneVacua84.line44_false_at_173
#print axioms LaneVacua84.premise42_true_at_173
#print axioms LaneVacua84.dens_Pl_g2
#print axioms LaneVacua84.Gl_46935
#print axioms LaneVacua84.line42_bridge
