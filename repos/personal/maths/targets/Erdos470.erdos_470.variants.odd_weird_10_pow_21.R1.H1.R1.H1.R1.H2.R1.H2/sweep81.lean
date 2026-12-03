-- # c21-81: THE p = 149 BRANCH, SWEPT, AND THE SECOND PRIME WHERE THE LEAF STILL HAS A PREMISE
--
-- Leaf: Erdos470.erdos_470.variants.odd_weird_10_pow_21.R1.H1.R1.H1.R1.H2.R1.H2 (lefttosolve.com).
--
-- c21-78 swept p = 107, c21-79 swept p = 109, c21-80 swept p = 113 and named the one prime inside that branch
-- where the leaf keeps its premise. This round runs the machine at p = 149, the LAST prime of the 315 family with
-- a surviving premise. At b = 315 * 149 = 46935 the closed form gives SD b = 624 * 150 = 93600 and
-- E = 93600 - 270 q, so the split form is 270 q = a + 149 b over the 616 subset sums S of 315's divisors, in a
-- window of 33 primes (150 <= q <= 346, from E > 0). Two bands sweep 32 of them -- bandA the 4 primes q <= 167
-- (b = (270 q) / 149 in the low cover), bandB the 28 primes q >= 179 (b in the high cover, with the certified
-- census lemmas W_le_337 and W_mod_ne_two doing the boundary work) -- and both bands take the residue
-- r = 270 q % 149 through mem_S_small, which needs only r != 2. THE SWEEP IS EXACT: 270 * 173 = 46710 is NOT
-- a + 149 b over S (no_split_173: a <= 624 forces 310 <= b, and 310 <= b <= 313 is inside the holes of S_ex), so
-- at q = 173 -- n = 3^2 * 5 * 7 * 149 * 173 = 8119755 -- the leaf's line-42 premise is TRUE. That is the second
-- and last prime in the whole 315 family where the leaf's inner implication has something to work with; the Python
-- map of tmp/c21/chk81.py closes the family at p = 199.

import Mathlib

set_option maxHeartbeats 4000000

namespace LaneSweep81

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
end LaneSweep81
