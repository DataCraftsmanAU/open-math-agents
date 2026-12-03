-- c21-74 (codex-21): the leaf's TARGET E in closed form on the 315 branch, and what that form forces at b = 33705.
--
-- closed71 gave P (315 p) = 624 + 309 p (the proper-divisor sum); c21-72 turned that into hb2 iff 105 <= p; c21-73 proved the
-- coverage ceiling P - 3. The one quantity in this leaf the lane has never had a closed form for is the leaf's own target: the
-- value its conclusion has to hit as a sum of divisors of n,
--
--     EOf n := sigma 1 n - 2 * n                                    (brief line 38)
--
-- This file gets it for the whole branch, from the divisor set. There is no multiplicativity API at this pin (sigma k n is the
-- sum of d ^ k over n.divisors, and there is no sigma_mul), so the lift is proved by moving the divisor SET:
--
--   SD_mul_prime     SD (b q) = SD b * (1 + q)              q prime, q not dividing b
--   SD_315pq         SD (315 p q) = 624 (1 + p) (1 + q)
--   E_315pq          E (315 p q) = 624 + 624 p + 624 q - 6 p q      CLOSED FORM FOR THE LEAF'S TARGET
--   E_six            6 | E (315 p q)                        the target is always a multiple of 6
--   SD_33705         SD 33705 = 67392        GSD_33705      gcd (SD 33705) (2 * 33705) = 18
--   E_33705_109      E (33705 * 109) = 65430                 derived from the closed form, no decide at this scale
--   window_needs_L_ge_19   G | E -> 0 < E -> E < L -> 19 <= L
--   sizing_caps_L    the leaf's own window sizing (2g+1)(2L+8g+8) <= P caps L at 5606 when P = 33687
--   E_out_of_reach   at (b, q) = (33705, 109) the conclusion half E < L is FALSE at EVERY admissible window
--   line42_fails     the leaf's line-42 premise FAILS here: 65430 IS a sum of distinct divisors of 33705
--
-- Why it matters. The leaf's inner implication (brief lines 44-48) concludes E < L and G < L from a window (L, g) sized by
-- (2g+1)(2L+8g+8) <= P. At the branch's smallest member the two closed forms give E = 65430 against P = 33687, so E < L asks
-- for L over 65430 while the sizing allows L at most 5606: that half of the conclusion is out of reach at every admissible
-- window, and the G < L half needs L >= 19 (G = 18, and G | E with 0 < E already forces 19 <= L). So at this instance the leaf
-- is not a ladder problem at all, and the file closes by locating the premise that carries it. Line 42 asks that E NOT be a sum
-- of DISTINCT divisors of b, and that premise is FALSE here: SD 33705 = 67392 and 67392 - 65430 = 1962 = 1605 + 321 + 35 + 1, four of
-- the twenty-four divisors of 33705 (and 1962 = 18 * 109 = G * q). The leaf is vacuous at (33705, 109), not refuted by it, and c21-73's ladder work stays intact.
--
-- Lane assets used: none. Self-contained over Mathlib; SD 315 = 624 here is closed71's P 315 + 315, so the two closed forms
-- cross-check. Tree credit: @AndrewRegnier, reduction artnoage (PR 97438).
import Mathlib

set_option maxHeartbeats 4000000

namespace LaneTarget74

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
theorem prime109 : Nat.Prime (109 : ℕ) := by decide
theorem b_eq : (33705 : ℕ) = 315 * 107 := by norm_num

/-- The divisor sum at the branch's smallest member, from the lift. -/
theorem SD_33705 : SD 33705 = 67392 := by
  rw [b_eq, SD_315p 107 prime107 (by norm_num : ¬ ((107 : ℕ) ∣ 315))]
  try norm_num

/-- The leaf's G = gcd (sigma 1 b) (2 b) at b = 33705 (sigma1_SD identifies the two divisor sums). -/
theorem GSD_33705 : Nat.gcd (SD 33705) (2 * 33705) = 18 := by rw [SD_33705]; norm_num

/-- **The leaf's target at (b, q) = (33705, 109)**, derived from the closed form (no decide at this scale). -/
theorem E_33705_109 : EOf (33705 * 109) = (65430 : ℤ) := by
  have h : (33705 * 109 : ℕ) = 315 * 107 * 109 := by rw [b_eq]
  rw [h, E_315pq 107 109 prime107 (by norm_num : ¬ ((107 : ℕ) ∣ 315)) prime109
    (by norm_num : ¬ ((109 : ℕ) ∣ 315 * 107))]
  try norm_num

theorem E_pos : (0 : ℤ) < EOf (33705 * 109) := by rw [E_33705_109]; norm_num
theorem G_dvd_E : (18 : ℤ) ∣ EOf (33705 * 109) := by rw [E_33705_109]; use 3635; norm_num

/-- **What the leaf's inner premises demand here:** G | E, 0 < E and E < L force 19 <= L (G = 18). -/
theorem window_needs_L_ge_19 {L E : ℤ} (hdvd : (18 : ℤ) ∣ E) (hpos : 0 < E) (hlt : E < L) :
    (19 : ℤ) ≤ L := by omega

/-- **What the leaf's sizing permits:** with 1 <= L, 1 <= g and (2g+1)(2L+8g+8) <= 33687 the window has L <= 5606. -/
theorem sizing_caps_L : ∀ L g : ℤ, 1 ≤ L -> 1 ≤ g -> (2*g+1)*(2*L+8*g+8) ≤ (33687 : ℤ) -> L ≤ 5606 := by
  intro L g hL hg hs
  have h1 : (3 : ℤ) ≤ 2*g + 1 := by omega
  have h3 : (2*L + 16 : ℤ) ≤ 2*L + 8*g + 8 := by omega
  have h4 : (0 : ℤ) ≤ 2*L + 8*g + 8 := by omega
  have h5 : (6*L + 48 : ℤ) ≤ (2*g+1)*(2*L+8*g+8) := by nlinarith
  omega

/-- **The gap.** At (b, q) = (33705, 109) the leaf's E < L is false at every admissible window: E = 65430, L <= 5606. -/
theorem E_out_of_reach {L g : ℤ} (hL : 1 ≤ L) (hg : 1 ≤ g)
    (hs : (2*g+1)*(2*L+8*g+8) ≤ (33687 : ℤ)) : ¬ (EOf (33705 * 109) < L) := by
  intro h
  rw [E_33705_109] at h
  have hcap := sizing_caps_L L g hL hg hs
  omega

/-- The leaf's line-42 premise, in decidable form: E is NOT a sum of DISTINCT divisors of b. -/
def Subsum (b E : ℕ) : Prop := ∃ s ⊆ b.divisors, s.sum id = E

/-- **The census verdict.** At (b, q) = (33705, 109) the target 65430 IS a sum of DISTINCT divisors of b: twenty of the
twenty-four, all of them except 1, 35, 321 and 1605. The arithmetic is SD 33705 = 67392 and
67392 - 65430 = 1962 = 1605 + 321 + 35 + 1 (and 1962 = 18 * 109 = G * q, the leaf own G). -/
def wit : Finset ℕ := (33705 : ℕ).divisors.filter (fun d => d ≠ 1 ∧ d ≠ 35 ∧ d ≠ 321 ∧ d ≠ 1605)

theorem wit_sub : wit ⊆ (33705 : ℕ).divisors := by native_decide
theorem wit_sum : wit.sum id = (65430 : ℕ) := by native_decide

theorem line42_fails : Subsum 33705 65430 := ⟨ wit, wit_sub, wit_sum ⟩
theorem not_leaf42 : ¬ (¬ (Subsum 33705 65430)) := fun h => h line42_fails

end LaneTarget74

#print axioms LaneTarget74.SD_mul_prime
#print axioms LaneTarget74.E_315pq
#print axioms LaneTarget74.E_six
#print axioms LaneTarget74.E_33705_109
#print axioms LaneTarget74.sizing_caps_L
#print axioms LaneTarget74.line42_fails
