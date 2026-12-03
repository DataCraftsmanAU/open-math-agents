-- # c21-86: THE TAIL OF THE 315 FAMILY, CLOSED IN THE LEAF'S OWN LANGUAGE
--
-- Leaf: Erdos470.erdos_470.variants.odd_weird_10_pow_21.R1.H1.R1.H1.R1.H2.R1.H2 (lefttosolve.com).
--
-- c21-84 and c21-85 closed the two branches of the 315 family that keep a premise (p = 149 and p = 113), inside the
-- leaf's own brief language. What was left open was the SIZE of the family: the lane knew from Python (chk80b.py) that
-- the windows die out past p = 199, and nothing in Lean said so. This round says so. With the closed form for the
-- leaf's target, E = 624(p+1) - (6p - 624) q, the leaf's own premises q prime, q not dividing 315p, and every prime
-- factor of b below q (so q >= p + 2) give:
--   * tail_neg: at p >= 209 the target E is NEGATIVE;
--   * tail_line43_fails: so the leaf's line-43 premise (0 < E) is FALSE at every tail instance;
--   * tail_line42_holds: and its line-42 premise is TRUE there, for a reason worth naming -- a sum of divisors is
--     non-negative and the target is negative, so no subsum of b.divisors can equal it;
--   * family_extent: if 0 < E (which the leaf needs at all), then p <= 207. THE FAMILY IS FINITE, IN LEAN;
--   * tail_vacuous: both at once, so the leaf's implication is vacuous at every tail instance.
-- The four definitions Pl, Rl, Gl, El and Line42, Line43 are the brief's lines 39-43 verbatim, as in the last two
-- rounds, so the verdict reads against the brief. Lane asset: sweep81's closed-form machine, restated here so this file
-- is self-contained over Mathlib. Tree credit: @AndrewRegnier, reduction artnoage (PR 97438).

import Mathlib

set_option maxHeartbeats 4000000

namespace LaneTail86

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
-- ============================================================================
-- THE LEAF'S BRIEF, LINES 38-43, VERBATIM: THE TAIL OF THE 315 FAMILY (p >= 209)
-- ============================================================================

/-- Brief line 39: the leaf's P, the sum over b.properDivisors. -/
def Pl (b : ℕ) : ℤ := ∑ d ∈ b.properDivisors, (d : ℤ)

/-- Brief line 40: the leaf's R, the subsums of b.properDivisors. -/
def Rl (b : ℕ) (x : ℤ) : Prop := ∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = x

/-- Brief line 41: the leaf's G, the gcd of sigma 1 b and 2*b. -/
def Gl (b : ℕ) : ℤ := (Nat.gcd (sigma 1 b) (2 * b) : ℕ)

/-- Brief lines 33 and 38: the leaf's target E at n = b*q. -/
def El (b q : ℕ) : ℤ := (sigma 1 (b * q) : ℤ) - 2 * ((b * q : ℕ) : ℤ)

/-- **Brief line 42, verbatim.** -/
def Line42 (b q : ℕ) : Prop := ¬ ∃ s ⊆ b.divisors, ∑ d ∈ s, (d : ℤ) = El b q

/-- **Brief line 43, verbatim (the second half, the one the tail answers).** -/
def Line43 (b q : ℕ) : Prop := (0 : ℤ) < El b q

/-- **THE CLOSED FORM, IN THE BRIEF'S LANGUAGE** (E_315pq restated as the leaf's E). -/
theorem El_closed (p q : ℕ) (hp : p.Prime) (hpd : ¬ (p ∣ 315)) (hq : q.Prime)
    (hqpd : ¬ (q ∣ 315 * p)) :
    El (315 * p) q = (624 : ℤ) + 624 * (p : ℤ) + 624 * (q : ℤ) - 6 * (p : ℤ) * (q : ℤ) := by
  show EOf (315 * p * q) = _
  exact E_315pq p q hp hpd hq hqpd

/-- **The closed form in split form: E = 624(p+1) - (6p - 624) q.** -/
theorem El_split (p q : ℕ) (hp : p.Prime) (hpd : ¬ (p ∣ 315)) (hq : q.Prime)
    (hqpd : ¬ (q ∣ 315 * p)) :
    El (315 * p) q = (624 : ℤ) * ((p : ℤ) + 1) - ((6 : ℤ) * (p : ℤ) - 624) * (q : ℤ) := by
  rw [El_closed p q hp hpd hq hqpd]
  ring

/-- **THE TAIL IS NEGATIVE.** At p >= 209 with q >= p + 2 (the leaf's own p < q, prime gap), E < 0. -/
theorem tail_neg (p q : ℕ) (hp : (209 : ℕ) ≤ p) (hq : p + 2 ≤ q)
    (hp' : p.Prime) (hpd : ¬ (p ∣ 315)) (hq' : q.Prime) (hqpd : ¬ (q ∣ 315 * p)) :
    El (315 * p) q < (0 : ℤ) := by
  rw [El_split p q hp' hpd hq' hqpd]
  have hpz : (209 : ℤ) ≤ (p : ℤ) := by exact_mod_cast hp
  have hqz : (p : ℤ) + 2 ≤ (q : ℤ) := by exact_mod_cast hq
  have hmul : (0 : ℤ) ≤ ((p : ℤ) - 209) * ((q : ℤ) - (p : ℤ) - 2) := by
    apply mul_nonneg <;> linarith
  nlinarith

/-- **THE LEAF'S LINE-43 PREMISE FAILS AT EVERY TAIL INSTANCE.** -/
theorem tail_line43_fails (p q : ℕ) (hp : (209 : ℕ) ≤ p) (hq : p + 2 ≤ q)
    (hp' : p.Prime) (hpd : ¬ (p ∣ 315)) (hq' : q.Prime) (hqpd : ¬ (q ∣ 315 * p)) :
    ¬ Line43 (315 * p) q := by
  intro h
  have hE := tail_neg p q hp hq hp' hpd hq' hqpd
  exact lt_irrefl _ (lt_trans h hE)

/-- **AND THE LEAF'S LINE-42 PREMISE IS TRUE THERE**, trivially and for a reason: a sum of divisors is
non-negative, and the target is negative, so no subsum can hit it. -/
theorem tail_line42_holds (p q : ℕ) (hp : (209 : ℕ) ≤ p) (hq : p + 2 ≤ q)
    (hp' : p.Prime) (hpd : ¬ (p ∣ 315)) (hq' : q.Prime) (hqpd : ¬ (q ∣ 315 * p)) :
    Line42 (315 * p) q := by
  intro h
  obtain ⟨ s, hs, hsum ⟩ := h
  have hnonneg : (0 : ℤ) ≤ ∑ d ∈ s, (d : ℤ) :=
    Finset.sum_nonneg (fun i _ => Nat.cast_nonneg _)
  have hE : El (315 * p) q < (0 : ℤ) := tail_neg p q hp hq hp' hpd hq' hqpd
  rw [← hsum] at hE
  linarith

/-- **THE FAMILY'S EXTENT, PROVED.** If E > 0 at a branch (the leaf's line-43 premise, which the leaf needs to get
anywhere), then p <= 207: no branch of the 315 family above that has a single instance. This is the bound the lane has
had only in Python (tmp/c21/chk80b.py, windows empty past p = 199). -/
theorem family_extent (p q : ℕ) (hp : (105 : ℕ) ≤ p) (hq : p + 2 ≤ q)
    (hp' : p.Prime) (hpd : ¬ (p ∣ 315)) (hq' : q.Prime) (hqpd : ¬ (q ∣ 315 * p))
    (hE : (0 : ℤ) < El (315 * p) q) : p ≤ 207 := by
  by_contra hcon
  have hpz : (208 : ℤ) ≤ (p : ℤ) := by
    push_neg at hcon
    exact_mod_cast hcon
  have hqz : (p : ℤ) + 2 ≤ (q : ℤ) := by exact_mod_cast hq
  have hmul : (0 : ℤ) ≤ ((p : ℤ) - 208) * ((q : ℤ) - (p : ℤ) - 2) := by
    apply mul_nonneg <;> linarith
  rw [El_split p q hp' hpd hq' hqpd] at hE
  nlinarith

/-- **THE TAIL IS VACUOUS, IN THE BRIEF'S OWN LANGUAGE.** At every branch of the 315 family with p >= 209 and every
q the leaf admits at it, the leaf's line-43 premise (0 < E) is FALSE and its line-42 premise is TRUE: the hypothesis
set has no instance, so the leaf's implication holds there for the cheapest of reasons. With branch113_vacuous and
branch149_vacuous (c21-84, c21-85) and family_extent, the 315 family is finished end to end. -/
theorem tail_vacuous (p q : ℕ) (hp : (209 : ℕ) ≤ p) (hq : p + 2 ≤ q)
    (hp' : p.Prime) (hpd : ¬ (p ∣ 315)) (hq' : q.Prime) (hqpd : ¬ (q ∣ 315 * p)) :
    Line42 (315 * p) q ∧ ¬ Line43 (315 * p) q :=
  ⟨ tail_line42_holds p q hp hq hp' hpd hq' hqpd,
    tail_line43_fails p q hp hq hp' hpd hq' hqpd ⟩

end LaneTail86

#print axioms LaneTail86.tail_vacuous
#print axioms LaneTail86.family_extent
#print axioms LaneTail86.tail_line42_holds
#print axioms LaneTail86.El_closed
