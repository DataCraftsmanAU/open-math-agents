-- # c21-98: THE p = 179 BRANCH, CLOSED IN THE LEAF'S OWN LANGUAGE, AND THE LEAF'S G CATCHES UP
--
-- Leaf: Erdos470.erdos_470.variants.odd_weird_10_pow_21.R1.H1.R1.H1.R1.H2.R1.H2 (lefttosolve.com).
--
-- c21-84 to c21-97 closed the two surviving branches, the tail, the finiteness bound, and p = 107, 109, 113, 127,
-- 131, 137, 139, 151, 157, 163, 167, 173 of the 315 family in the brief's own words. This round takes the next clean
-- branch off sweep81's census map: b = 56385 = 315 * 179, whose window is 12 primes (181 <= q <= 241) -- 494 at
-- p = 107, 64 at 131, 31 at 151, 20 at 167, 15 at 173. The target is E = 112320 - 450 q (El_179), the proper
-- divisors of b sum to 55935 (Pl_56385), and the leaf's G at this b is 90 (Gl_56385, the gcd of 112320 and 112770)
-- against the target's coefficient 450 = 6p - 624, which is 5 times it (coef_div_Gl): the closest the two numbers
-- have ever been, and the fifth distinct ratio in six branches (3 at 167, 23 at 173, 1 at 107, 109, 139, 149).
-- The shape is the one c21-94 and c21-95 established for every branch above p = 156: the coefficient 450 is above
-- 2p = 358 (coef_gt_2p), so the quotient f = (450 q) / 179 clears 306, the ceiling of the low cover, at every
-- window prime (low_cover_ceiling, bandA_empty); the high cover carries all 12 of them, f from 455 to 605
-- (bandB_total); the shifted case has no instance, since r = 450 q mod 179 is 92q mod 179 and r = 2 asks for
-- q = 144 mod 179, neither 144 nor 323 of which is prime (shift_instances); and the top band is empty --
-- 450 * 241 = 108450 falls short of 111696 = 624 * 179 (top_band_empty), the case c21-96 found alive at 167.
-- part_sum certifies 0 + 12 = 12, and one band lemma is the whole census: no gap lemma, no named membership lemma.
-- Pl, Rl, Gl, El, Line42 are brief lines 39-42 verbatim; line42_bridge carries the census across the cast,
-- premise42_fails_on_the_window gives the leaf's line-42 premise FALSE at EVERY prime of the window, and
-- branch179_vacuous is the branch verdict.
-- Lane assets: sweep77.lean (the generic 315 machinery) and vacua97.lean (the covers, the split bridge, the window
-- lemma, and the named members in_S_308 / in_S_309 / in_S_315 / in_S_316 / in_S_624), restated here so this file is
-- self-contained over Mathlib. The splice anchors are found by pattern, as in c21-95 to c21-97.
-- Tree credit: @AndrewRegnier, reduction artnoage (PR 97438).

import Mathlib

set_option maxHeartbeats 4000000

namespace LaneVacua98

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
theorem prime179 : Nat.Prime (179 : ℕ) := by norm_num
theorem b_eq : (56385 : ℕ) = 315 * 179 := by norm_num

/-- The divisor sum at b = 56385 (the same lift as sweep77's SD_315). -/
theorem SD_56385 : SD 56385 = 112320 := by
  rw [b_eq, SD_315p 179 prime179 (by norm_num : ¬ ((179 : ℕ) ∣ 315))]
  try norm_num

/-- The one ring step (c21-75). -/
theorem E_fact (p q : ℤ) : 624 + 624*p + 624*q - 6*p*q = 6 * (10920 - (p - 104) * (q - 104)) := by ring

/-- The abundance, factorised (c21-75). -/
theorem E_ab (p q : ℕ) (hp : p.Prime) (hpd : ¬ (p ∣ 315)) (hq : q.Prime)
    (hqpd : ¬ (q ∣ 315 * p)) :
    EOf (315 * p * q) = 6 * (10920 - ((p : ℤ) - 104) * ((q : ℤ) - 104)) := by
  rw [E_315pq p q hp hpd hq hqpd, E_fact]

/-- **The target at p = 179 is SD b minus 450 q.** The identity every census run uses. -/
theorem E_179q (q : ℕ) (hq : q.Prime) (hqpd : ¬ (q ∣ 315 * 179)) :
    EOf (315 * 179 * q) = (112320 : ℤ) - 450 * (q : ℤ) := by
  rw [E_ab 179 q prime179 (by norm_num : ¬ ((179 : ℕ) ∣ 315)) hq hqpd]
  ring

/-- **The subset sums of the divisors of 315**, as a powerset image: 4096 subsets, so the description is honest and cheap. -/
def S : Finset ℕ := (315 : ℕ).divisors.powerset.image (fun s => s.sum id)

/-- **Nine holes, exactly.** The subset sums of 315's divisors cover [0, 624] except 2, the values just below 315 that
need the divisor 315 itself, and the complements of those near 624. -/
theorem S_ex : Finset.Icc 0 624 \ S =
    {2, 307, 310, 311, 312, 313, 314, 317, 622} := by native_decide

/-- **Complement arithmetic** (c21-76). Remove divisors summing to 450 q and what is left sums to the target. -/
theorem div_sum_compl (q : ℕ) (C : Finset ℕ) (hC : C ⊆ (56385 : ℕ).divisors)
    (hc : C.sum id = 450 * q) : ((56385 : ℕ).divisors \ C).sum id = 112320 - 450 * q := by
  have hsplit : ((56385 : ℕ).divisors \ C).sum id + C.sum id = (56385 : ℕ).divisors.sum id :=
    Finset.sum_sdiff hC
  have hd : (56385 : ℕ).divisors.sum id = 112320 := SD_56385
  rw [hc, hd] at hsplit
  omega

/-- **Line 42, as a Prop.** The leaf's premise at the prime q: its target is NOT a sum of distinct divisors of b. -/
def P42 (q : ℕ) : Prop := ∃ s ⊆ (56385 : ℕ).divisors, s.sum id = (112320 - 450 * q : ℕ)

/-- **THE CENSUS MACHINE** (c21-76): 450 q a subset-sum of b's divisors implies the target IS a subset-sum, i.e. line 42 FALSE. -/
theorem line42_fails_of (q : ℕ) (C : Finset ℕ) (hC : C ⊆ (56385 : ℕ).divisors)
    (hc : C.sum id = 450 * q) :
    P42 q :=
  Exists.intro ((56385 : ℕ).divisors \ C) ⟨ Finset.sdiff_subset, div_sum_compl q C hC hc ⟩

/-- **THE WINDOW.** The primes the leaf's abundance premise admits at p = 179 (0 < E needs 450 q < 112320, i.e. q <= 249). -/
def W : Finset ℕ := (Finset.Icc 181 241).filter (fun q => q.Prime ∧ ¬ (q ∣ 56385))

/-- 12 of them, certified: the window keeps shrinking as p grows. -/
theorem W_card : W.card = 12 := by native_decide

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

/-- **Membership by size.** Below 179 the only hole is 2, and 2 is exactly the residue the bands shift away from. -/
theorem mem_S_small {n : ℕ} (h : n ≤ 108) (h2 : n ≠ 2) : n ∈ S := by
  by_cases h0 : n = 0
  · rw [h0]; exact zero_in_S
  · by_cases h1 : n = 1
    · rw [h1]; exact one_in_S
    · exact S_cover_low (Finset.mem_Icc.mpr ⟨ by omega, by omega ⟩)


/-- **Divisibility is enough** to be a divisor of 56385: the definition unfolds to a filter. -/
theorem mem_divs (y : ℕ) (h : y ∣ 56385) : y ∈ (56385 : ℕ).divisors := by
  have hpos : 0 < y := Nat.pos_of_dvd_of_pos h (by omega)
  show y ∈ (Finset.Icc 1 56385).filter (fun x => x ∣ 56385)
  exact Finset.mem_filter.mpr ⟨ Finset.mem_Icc.mpr ⟨ hpos, Nat.le_of_dvd (by omega) h ⟩, h ⟩

/-- Divisors of 315 are divisors of 56385 (179 * 315). -/
theorem divs315_sub : (315 : ℕ).divisors ⊆ (56385 : ℕ).divisors := by
  refine Finset.subset_iff.mpr (fun d hd => ?_)
  have hdle : d ∣ 315 := Nat.dvd_of_mem_divisors hd
  have h315 : (315 : ℕ) ∣ 56385 := ⟨ 179, by norm_num ⟩
  have h34 : d ∣ 56385 := Nat.dvd_trans hdle h315
  have hpos : 0 < d := Nat.pos_of_dvd_of_pos hdle (by omega)
  show d ∈ (Finset.Icc 1 56385).filter (fun x => x ∣ 56385)
  exact Finset.mem_filter.mpr ⟨ Finset.mem_Icc.mpr ⟨ hpos, Nat.le_of_dvd (by omega) h34 ⟩, h34 ⟩

/-- **179 times a divisor of 315 divides 56385.** -/
theorem div_mul179 (d : ℕ) (hd : d ∣ 315) : (179 * d) ∣ 56385 := by
  obtain ⟨ k, hk ⟩ := hd
  exact ⟨ k, by rw [show (56385 : ℕ) = 179 * 315 by ring, hk]; ring ⟩

/-- **The two halves of a split subset** sit inside the divisors of 56385. -/
theorem split_sub (A B : Finset ℕ) (hA : A ⊆ (315 : ℕ).divisors) (hB : B ⊆ (315 : ℕ).divisors) :
    (B.image (fun x => 179 * x)) ∪ A ⊆ (56385 : ℕ).divisors := by
  refine Finset.subset_iff.mpr (fun y hy => ?_)
  rcases Finset.mem_union.mp hy with hy | hy
  · obtain ⟨ d, hd, rfl ⟩ := (Finset.mem_image (s := B) (f := fun x => 179 * x)).mp hy
    exact mem_divs _ (div_mul179 d (Nat.dvd_of_mem_divisors (hB hd)))
  · exact mem_divs _ (Nat.dvd_trans (Nat.dvd_of_mem_divisors (hA hy)) ⟨ 179, by norm_num ⟩)

/-- **The halves are disjoint:** a multiple of 179 cannot divide 315, and every divisor of 315 does. -/
theorem disj315 (A B : Finset ℕ) (hA : A ⊆ (315 : ℕ).divisors) (hB : B ⊆ (315 : ℕ).divisors) :
    Disjoint (B.image (fun x => 179 * x)) A := by
  apply Finset.disjoint_left.mpr
  intro y hy1 hy2
  obtain ⟨ d, hd, hy ⟩ := (Finset.mem_image (s := B) (f := fun x => 179 * x)).mp hy1
  have hb : (179 : ℕ) ∣ y := ⟨ d, hy.symm ⟩
  have hd' : y ∣ 315 := Nat.dvd_of_mem_divisors (hA hy2)
  exact absurd (Nat.dvd_trans hb hd') (by norm_num : ¬ ((179 : ℕ) ∣ 315))

/-- **179 times a subset sum of 315's divisors.** -/
theorem sum_image_mul (B : Finset ℕ) : (B.image (fun x => 179 * x)).sum id = 179 * B.sum id := by
  rw [Finset.sum_image]
  · simp only [id_eq, Finset.mul_sum]
  · exact fun x _ y _ h => Nat.eq_of_mul_eq_mul_left (by decide : 0 < (179 : ℕ)) h

/-- **SPLIT FORM: the sum of a split subset.** -/
theorem split_sum (A B : Finset ℕ) (hA : A ⊆ (315 : ℕ).divisors) (hB : B ⊆ (315 : ℕ).divisors) :
    ((B.image (fun x => 179 * x)) ∪ A).sum id = 179 * B.sum id + A.sum id := by
  rw [Finset.sum_union (disj315 A B hA hB), sum_image_mul]

set_option maxRecDepth 12000 in theorem S_mem (n : ℕ) : n ∈ S <-> ∃ s ∈ (315 : ℕ).divisors.powerset, s.sum id = n := Finset.mem_image

theorem split_to_P42 {q a b : ℕ} (ha : a ∈ S) (hb : b ∈ S) (h : a + 179 * b = 450 * q) : P42 q := by
  obtain ⟨ A, hA, hAs ⟩ := (S_mem a).mp ha
  obtain ⟨ B, hB, hBs ⟩ := (S_mem b).mp hb
  have hA2 : A ⊆ (315 : ℕ).divisors := Finset.mem_powerset.mp hA
  have hB2 : B ⊆ (315 : ℕ).divisors := Finset.mem_powerset.mp hB
  refine line42_fails_of q ((B.image (fun x => 179 * x)) ∪ A) (split_sub A B hA2 hB2) ?_
  rw [split_sum A B hA2 hB2, hBs, hAs]
  omega

theorem mem_W {q : ℕ} (hq : q ∈ W) : 181 ≤ q ∧ q ≤ 241 ∧ q.Prime ∧ ¬ (q ∣ 56385) := by
  set_option maxRecDepth 12000 in
  have hf := (Finset.mem_filter (s := Finset.Icc 181 241)
    (p := fun q => q.Prime ∧ ¬ (q ∣ 56385))).mp hq
  have hi := Finset.mem_Icc.mp hf.1
  exact ⟨ hi.1, hi.2, hf.2.1, hf.2.2 ⟩

/-- **Membership below 179.** The only hole of S below 179 is 2, and 2 is exactly the residue the band shifts away from. -/
theorem mem_S_179 {n : ℕ} (h : n ≤ 178) (h2 : n ≠ 2) : n ∈ S := by
  by_cases h0 : n = 0
  · rw [h0]; exact zero_in_S
  · by_cases h1 : n = 1
    · rw [h1]; exact one_in_S
    · exact S_cover_low (Finset.mem_Icc.mpr ⟨ by omega, by omega ⟩)

/-- **WHY THE LOW BAND IS EMPTY HERE** (the family fact c21-94 established and this branch re-verifies). The
coefficient is 6p - 624, so coef >= 2p exactly when p >= 156; at p = 179 that is 450 against 2p = 358 (coef_gt_2p).
Then for q >= p + 1 the quotient f = (450 q) / 179 is at least coef, which clears 306, the ceiling of the LOW cover
(low_cover_ceiling), and bandA_empty certifies that no prime of the window has its f in [3 , 306]. -/
theorem coef_gt_2p : (2 : ℕ) * 179 < 450 := by norm_num
theorem low_cover_ceiling {q f : ℕ} (hf : f = (450 * q) / 179) (hlo : 181 ≤ q) : 306 < f := by omega

/-- **The low band is empty, certified.** -/
theorem bandA_empty : (W.filter (fun q => (450 * q) / 179 ≤ 306)).card = 0 := by native_decide

/-- **Every window prime sits in the HIGH cover**: f is in [318 , 621] over the whole window (455 is its lowest
value, 605 its highest), which is why one band lemma is the whole census here. -/
theorem bandB_total : ∀ q ∈ W , 318 ≤ (450 * q) / 179 ∧ (450 * q) / 179 ≤ 621 := by native_decide

/-- **THE BAND: every window prime splits.** One symbolic lemma for all 12 of them. The residue 2 is shifted to
a = 181 with b down by one, and f - 1 stays in the high cover because f is at least 455. -/
theorem band {q : ℕ} (hq : q ∈ W) :
    ∃ a b , a ∈ S ∧ b ∈ S ∧ 450 * q = a + 179 * b := by
  have hW := mem_W hq
  set r := (450 * q) % 179
  set f := (450 * q) / 179
  have hdiv : 179 * f + r = 450 * q := Nat.div_add_mod (450 * q) 179
  have hrle : r < 179 := Nat.mod_lt (450 * q) (by omega : 0 < (179 : ℕ))
  by_cases hr2 : r = 2
  · refine ⟨ 181 , f - 1 , S_cover_low (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , S_cover_high (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , ?_ ⟩
    rw [hr2] at hdiv
    omega
  · refine ⟨ r , f , mem_S_179 (by omega) hr2 , S_cover_high (Finset.mem_Icc.mpr ⟨ by omega , by omega ⟩) , ?_ ⟩
    omega

/-- **How many window primes hit the shifted case** (residue 2): 0. r = 92 q mod 179, so r = 2 asks for
q = 144 mod 179. The band lemma proves the split for both cases, so this is a census fact, not a hypothesis. -/
theorem shift_instances : (W.filter (fun q => (450 * q) % 179 = 2)).card = 0 := by native_decide

/-- **THE TOP BAND IS EMPTY HERE**: its a would be 450 q - 624 * 179 = 450 q - 111696, and the window's top prime gives
450 * 241 = 108450, which falls short of 111696. So there is no third part. -/
theorem top_band_empty : (450 * 241 : ℕ) < 111696 := by norm_num

/-- **EVERY WINDOW PRIME SPLITS.** No gap lemmas, no named membership lemmas: one band. -/
theorem split_of_window {q : ℕ} (hq : q ∈ W) :
    ∃ a b , a ∈ S ∧ b ∈ S ∧ 450 * q = a + 179 * b := band hq

/-- **THE 12-PRIME SWEEP: the leaf's line-42 premise is FALSE at every prime of the window at p = 179.** -/
theorem line42_throughout (q : ℕ) (hq : q ∈ W) : P42 q := by
  obtain ⟨ a , b , ha , hb , h ⟩ := split_of_window hq
  exact split_to_P42 ha hb h.symm

/-- The premise itself, negated: the b = 56385 branch has nothing to work with anywhere in its own abundance window. -/
theorem leaf42_false_throughout (q : ℕ) (hq : q ∈ W) : ¬ (¬ (P42 q)) :=
  fun h => h (line42_throughout q hq)

/-- **The partition is certified:** 0 + 12 = 12. The empty part is the low band (c21-94's family fact), and the
high band carries the window to its top, so there is no gap part and no top part. -/
theorem partA : (W.filter (fun q => (450 * q) / 179 ≤ 306)).card = 0 := by native_decide
theorem partB : (W.filter (fun q => 318 ≤ (450 * q) / 179 ∧ (450 * q) / 179 ≤ 621)).card = 12 := by native_decide
theorem part_sum : 0 + 12 = 12 := by omega

-- ============================================================================
-- THE LEAF'S BRIEF, LINES 39-42, VERBATIM, AT b = 56385 (the p = 179 branch)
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

/-- The proper-divisor sum of 56385, computed: 55935. -/
theorem Psum_56385 : ∑ d ∈ (56385 : ℕ).properDivisors, d = 55935 := by native_decide

/-- **The Z reading of the proper-divisor sum** (cover82's PZ_cast, the shape that keeps numerals out of the kernel's
recursion path; c21-87 lost a cycle to that trap). -/
theorem PZ_cast (n : ℕ) : (∑ d ∈ n.properDivisors, (d : ℤ)) = ((∑ d ∈ n.properDivisors, d : ℕ) : ℤ) := by
  rw [Nat.cast_sum]

/-- **The leaf's P at b = 56385 is 55935.** -/
theorem Pl_56385 : Pl 56385 = (55935 : ℤ) := by
  show (∑ d ∈ (56385 : ℕ).properDivisors, (d : ℤ)) = _
  rw [PZ_cast]
  exact_mod_cast Psum_56385

/-- **The leaf's G at b = 56385 is 90** (the gcd of 112320 and 112770), against the target's coefficient 450 = 6p - 624,
which is 5 times it (coef_div_Gl). The pair coincides only at p = 107, 109, 139, 149. -/
theorem Gl_56385 : Gl 56385 = (90 : ℤ) := by
  show (Nat.gcd (sigma 1 56385) (2 * 56385) : ℤ) = _
  exact_mod_cast (by native_decide : Nat.gcd (sigma 1 56385) (2 * 56385) = 90)
theorem coef_div_Gl : (450 : ℤ) = 5 * Gl 56385 := by
  rw [Gl_56385]
  norm_num

/-- **The leaf's target E at b = 56385**, from the branch's closed form. -/
theorem El_179 (q : ℕ) (hq : q.Prime) (hqpd : ¬ (q ∣ 315 * 179)) :
    El 56385 q = (112320 : ℤ) - 450 * (q : ℤ) := by
  show EOf (56385 * q) = _
  rw [show (56385 : ℕ) * q = 315 * 179 * q from by rw [b_eq], E_179q q hq hqpd]

/-- **THE BRIDGE.** The brief's line-42 premise at b = 56385 IS the arithmetic statement the census runs, so the
kernel-checked Nat results say what the brief says. -/
theorem line42_bridge (q : ℕ) (hq : q.Prime) (hqpd : ¬ (q ∣ 315 * 179)) (hbound : 450 * q ≤ 112320) :
    Line42 56385 q ↔ ¬ ∃ s ⊆ (56385 : ℕ).divisors, s.sum id = 112320 - 450 * q := by
  have hE : El 56385 q = (112320 : ℤ) - 450 * (q : ℤ) := El_179 q hq hqpd
  have hcast : ((112320 - 450 * q : ℕ) : ℤ) = (112320 : ℤ) - 450 * (q : ℤ) := Nat.cast_sub hbound
  constructor
  · intro h ⟨ s, hs, hsum ⟩
    exact h ⟨ s, hs, by
      rw [hE, ← Nat.cast_sum]
      rw [show (∑ d ∈ s, d) = 112320 - 450 * q from hsum]
      exact hcast ⟩
  · intro h ⟨ s, hs, hsum ⟩
    refine h ⟨ s, hs, ?_ ⟩
    rw [← Nat.cast_sum, hE] at hsum
    rw [← hcast] at hsum
    exact Int.ofNat_inj.mp hsum

/-- **THE LEAF'S LINE-42 PREMISE FAILS AT EVERY PRIME OF THE p = 179 WINDOW** -- all 12 of them, in the brief's
integers. sweep81's census map listed this branch as clean in Nat; the band machine here does it in the brief's words. -/
theorem premise42_fails_on_the_window {q : ℕ} (hq : q ∈ W) : ¬ Line42 56385 q := by
  obtain ⟨ hlo, hhi, hqp, hqpd34 ⟩ := mem_W hq
  have hqpd : ¬ (q ∣ 315 * 179) := fun hd => hqpd34 (by rw [b_eq]; exact hd)
  intro hA
  exact (line42_bridge q hqp hqpd (by omega)).mp hA (line42_throughout q hq)

/-- **THE WHOLE p = 179 BRANCH IS VACUOUS, IN THE BRIEF'S OWN LANGUAGE.** At every one of the 12 window primes the
leaf's line-42 premise is false, so its hypothesis set has no member at b = 56385 and its implication holds throughout
the branch for the cheapest of reasons. -/
theorem branch179_vacuous : ∀ q ∈ W, ¬ Line42 56385 q :=
  fun q hq => premise42_fails_on_the_window hq

end LaneVacua98

#print axioms LaneVacua98.branch179_vacuous
#print axioms LaneVacua98.premise42_fails_on_the_window
#print axioms LaneVacua98.line42_bridge
#print axioms LaneVacua98.Gl_56385
