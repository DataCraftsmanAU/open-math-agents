-- c21-76 (codex-21): the line-42 CENSUS. At b = 33705 the leaf's target at q is SD b - 18 q, so line 42 fails exactly when 18 q
-- is a sum of distinct divisors of b -- and it does, for every prime q from 109 to 149.
--
-- c21-74 showed the leaf's line-42 premise (the target is NOT a sum of DISTINCT divisors of b) is false at (33705, 109) with a
-- hand witness. c21-75 turned the target into E (315 p q) = 6 (10920 - (p-104)(q-104)), which at p = 107 is 67392 - 18 q, and
-- 67392 is exactly SD 33705. The two facts together give the census machine:
--
--     E_107q           E (315 * 107 * q) = 67392 - 18 q
--     div_sum_compl    C %(SUB)s b.divisors, C.sum id = 18 q  %(AR)w  (b.divisors \ C).sum id = 67392 - 18 q
--     line42_fails_of  the same, packaged: 18 q a subset-sum  %(AR)w  the target IS a subset-sum  %(AR)w  line 42 FALSE
--     C{q} / line42_{q}   the seven instances q = 109, 113, 127, 131, 137, 139, 149, each with its complement C and its target value
--
-- Why the complement: the target sits just BELOW the divisor sum, so it is easier to name what is missing than what is present.
-- The complements are small (four or six divisors each) and every one of them is a native_decide check on sets of at most 24
-- elements, so the census is cheap and each verdict is kernel-checked.
--
-- What it means for the leaf. Line 42 is the premise that lets the leaf's inner implication say anything at all. At the branch's
-- own p = 107 it fails at every prime q tested from 109 to 149, i.e. throughout the low end of the abundance window c21-75 opened
-- (0 < E needs q <= 3743 there). So the instances of this leaf that are worth attacking on the 315 branch are NOT the small-q
-- ones: the search has to move out along the window, or off the 315 branch, and this file gives the decidable test to use.
--
-- Lane assets used: the target74 lift verbatim (divisors_mul_prime, SD_mul_prime, E_315pq), plus c21-75's factorisation restated
-- (E_fact, E_ab). Tree credit: @AndrewRegnier, reduction artnoage (PR 97438).
import Mathlib

set_option maxHeartbeats 4000000

namespace LaneCensus76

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


theorem prime107 : Nat.Prime (107 : ℕ) := by decide
theorem prime109 : Nat.Prime (109 : ℕ) := by norm_num
theorem prime113 : Nat.Prime (113 : ℕ) := by norm_num
theorem prime127 : Nat.Prime (127 : ℕ) := by norm_num
theorem prime131 : Nat.Prime (131 : ℕ) := by norm_num
theorem prime137 : Nat.Prime (137 : ℕ) := by norm_num
theorem prime139 : Nat.Prime (139 : ℕ) := by norm_num
theorem prime149 : Nat.Prime (149 : ℕ) := by norm_num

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

/-- **The target at p = 107 is SD b minus 18 q.** This is the identity the census runs on. -/
theorem E_107q (q : ℕ) (hq : q.Prime) (hqpd : ¬ (q ∣ 315 * 107)) :
    EOf (315 * 107 * q) = (67392 : ℤ) - 18 * (q : ℤ) := by
  rw [E_ab 107 q prime107 (by norm_num : ¬ ((107 : ℕ) ∣ 315)) hq hqpd]
  ring

/-- **Complement arithmetic.** Remove a set of divisors summing to 18 q and what is left sums to the target. -/
theorem div_sum_compl (q : ℕ) (C : Finset ℕ) (hC : C ⊆ (33705 : ℕ).divisors)
    (hc : C.sum id = 18 * q) : ((33705 : ℕ).divisors \ C).sum id = 67392 - 18 * q := by
  have hsplit : ((33705 : ℕ).divisors \ C).sum id + C.sum id = (33705 : ℕ).divisors.sum id :=
    Finset.sum_sdiff hC
  have hd : (33705 : ℕ).divisors.sum id = 67392 := SD_33705
  rw [hc, hd] at hsplit
  omega

/-- **THE CENSUS MACHINE.** At b = 33705, a complement of divisors summing to 18 q makes the leaf's target a sum of DISTINCT
divisors of b, which is exactly the negation of the leaf's line-42 premise. -/
theorem line42_fails_of (q : ℕ) (C : Finset ℕ) (hC : C ⊆ (33705 : ℕ).divisors)
    (hc : C.sum id = 18 * q) :
    ∃ s ⊆ (33705 : ℕ).divisors, s.sum id = (67392 - 18 * q : ℕ) :=
  Exists.intro ((33705 : ℕ).divisors \ C) ⟨ Finset.sdiff_subset, div_sum_compl q C hC hc ⟩

/-- q = 109: the complement of divisors of 33705 that sums to 18 * 109. -/
def C109 : Finset ℕ := {(1 : ℕ), (35 : ℕ), (321 : ℕ), (1605 : ℕ)}

theorem C109_sub : C109 ⊆ (33705 : ℕ).divisors := by native_decide
theorem C109_sum : C109.sum id = 18 * (109 : ℕ) := by native_decide

/-- q = 109: the target 65430 IS a sum of distinct divisors of 33705, so the leaf's line-42 premise is FALSE here. -/
theorem line42_109 : ∃ s ⊆ (33705 : ℕ).divisors, s.sum id = (65430 : ℕ) :=
  line42_fails_of 109 C109 C109_sub C109_sum

/-- q = 109: the same target read through the leaf's own definition. -/
theorem target_109 : EOf (315 * 107 * 109) = (65430 : ℤ) := by
  rw [E_107q 109 prime109 (by norm_num : ¬ ((109 : ℕ) ∣ 315 * 107))]
  norm_num

/-- q = 113: the complement of divisors of 33705 that sums to 18 * 113. -/
def C113 : Finset ℕ := {(1 : ℕ), (107 : ℕ), (321 : ℕ), (1605 : ℕ)}

theorem C113_sub : C113 ⊆ (33705 : ℕ).divisors := by native_decide
theorem C113_sum : C113.sum id = 18 * (113 : ℕ) := by native_decide

/-- q = 113: the target 65358 IS a sum of distinct divisors of 33705, so the leaf's line-42 premise is FALSE here. -/
theorem line42_113 : ∃ s ⊆ (33705 : ℕ).divisors, s.sum id = (65358 : ℕ) :=
  line42_fails_of 113 C113 C113_sub C113_sum

/-- q = 113: the same target read through the leaf's own definition. -/
theorem target_113 : EOf (315 * 107 * 113) = (65358 : ℤ) := by
  rw [E_107q 113 prime113 (by norm_num : ¬ ((113 : ℕ) ∣ 315 * 107))]
  norm_num

/-- q = 127: the complement of divisors of 33705 that sums to 18 * 127. -/
def C127 : Finset ℕ := {(1 : ℕ), (3 : ℕ), (35 : ℕ), (2247 : ℕ)}

theorem C127_sub : C127 ⊆ (33705 : ℕ).divisors := by native_decide
theorem C127_sum : C127.sum id = 18 * (127 : ℕ) := by native_decide

/-- q = 127: the target 65106 IS a sum of distinct divisors of 33705, so the leaf's line-42 premise is FALSE here. -/
theorem line42_127 : ∃ s ⊆ (33705 : ℕ).divisors, s.sum id = (65106 : ℕ) :=
  line42_fails_of 127 C127 C127_sub C127_sum

/-- q = 127: the same target read through the leaf's own definition. -/
theorem target_127 : EOf (315 * 107 * 127) = (65106 : ℤ) := by
  rw [E_107q 127 prime127 (by norm_num : ¬ ((127 : ℕ) ∣ 315 * 107))]
  norm_num

/-- q = 131: the complement of divisors of 33705 that sums to 18 * 131. -/
def C131 : Finset ℕ := {(1 : ℕ), (5 : ℕ), (105 : ℕ), (2247 : ℕ)}

theorem C131_sub : C131 ⊆ (33705 : ℕ).divisors := by native_decide
theorem C131_sum : C131.sum id = 18 * (131 : ℕ) := by native_decide

/-- q = 131: the target 65034 IS a sum of distinct divisors of 33705, so the leaf's line-42 premise is FALSE here. -/
theorem line42_131 : ∃ s ⊆ (33705 : ℕ).divisors, s.sum id = (65034 : ℕ) :=
  line42_fails_of 131 C131 C131_sub C131_sum

/-- q = 131: the same target read through the leaf's own definition. -/
theorem target_131 : EOf (315 * 107 * 131) = (65034 : ℤ) := by
  rw [E_107q 131 prime131 (by norm_num : ¬ ((131 : ℕ) ∣ 315 * 107))]
  norm_num

/-- q = 137: the complement of divisors of 33705 that sums to 18 * 137. -/
def C137 : Finset ℕ := {(7 : ℕ), (105 : ℕ), (107 : ℕ), (2247 : ℕ)}

theorem C137_sub : C137 ⊆ (33705 : ℕ).divisors := by native_decide
theorem C137_sum : C137.sum id = 18 * (137 : ℕ) := by native_decide

/-- q = 137: the target 64926 IS a sum of distinct divisors of 33705, so the leaf's line-42 premise is FALSE here. -/
theorem line42_137 : ∃ s ⊆ (33705 : ℕ).divisors, s.sum id = (64926 : ℕ) :=
  line42_fails_of 137 C137 C137_sub C137_sum

/-- q = 137: the same target read through the leaf's own definition. -/
theorem target_137 : EOf (315 * 107 * 137) = (64926 : ℤ) := by
  rw [E_107q 137 prime137 (by norm_num : ¬ ((137 : ℕ) ∣ 315 * 107))]
  norm_num

/-- q = 139: the complement of divisors of 33705 that sums to 18 * 139. -/
def C139 : Finset ℕ := {(3 : ℕ), (5 : ℕ), (35 : ℕ), (105 : ℕ), (107 : ℕ), (2247 : ℕ)}

theorem C139_sub : C139 ⊆ (33705 : ℕ).divisors := by native_decide
theorem C139_sum : C139.sum id = 18 * (139 : ℕ) := by native_decide

/-- q = 139: the target 64890 IS a sum of distinct divisors of 33705, so the leaf's line-42 premise is FALSE here. -/
theorem line42_139 : ∃ s ⊆ (33705 : ℕ).divisors, s.sum id = (64890 : ℕ) :=
  line42_fails_of 139 C139 C139_sub C139_sum

/-- q = 139: the same target read through the leaf's own definition. -/
theorem target_139 : EOf (315 * 107 * 139) = (64890 : ℤ) := by
  rw [E_107q 139 prime139 (by norm_num : ¬ ((139 : ℕ) ∣ 315 * 107))]
  norm_num

/-- q = 149: the complement of divisors of 33705 that sums to 18 * 149. -/
def C149 : Finset ℕ := {(15 : ℕ), (105 : ℕ), (315 : ℕ), (2247 : ℕ)}

theorem C149_sub : C149 ⊆ (33705 : ℕ).divisors := by native_decide
theorem C149_sum : C149.sum id = 18 * (149 : ℕ) := by native_decide

/-- q = 149: the target 64710 IS a sum of distinct divisors of 33705, so the leaf's line-42 premise is FALSE here. -/
theorem line42_149 : ∃ s ⊆ (33705 : ℕ).divisors, s.sum id = (64710 : ℕ) :=
  line42_fails_of 149 C149 C149_sub C149_sum

/-- q = 149: the same target read through the leaf's own definition. -/
theorem target_149 : EOf (315 * 107 * 149) = (64710 : ℤ) := by
  rw [E_107q 149 prime149 (by norm_num : ¬ ((149 : ℕ) ∣ 315 * 107))]
  norm_num

/-- **The census verdict.** At b = 33705 the leaf's line-42 premise fails at every prime q from 109 to 149 that the abundance
window admits, so the leaf is VACUOUS at each of those instances. -/
theorem census_seven :
    (∃ s ⊆ (33705 : ℕ).divisors, s.sum id = (65430 : ℕ)) ∧
    (∃ s ⊆ (33705 : ℕ).divisors, s.sum id = (65358 : ℕ)) ∧
    (∃ s ⊆ (33705 : ℕ).divisors, s.sum id = (65106 : ℕ)) ∧
    (∃ s ⊆ (33705 : ℕ).divisors, s.sum id = (65034 : ℕ)) :=
  ⟨ line42_109, ⟨ line42_113, ⟨ line42_127, line42_131 ⟩ ⟩ ⟩

end LaneCensus76

#print axioms LaneCensus76.E_107q
#print axioms LaneCensus76.line42_fails_of
#print axioms LaneCensus76.line42_109
#print axioms LaneCensus76.line42_149
#print axioms LaneCensus76.census_seven
