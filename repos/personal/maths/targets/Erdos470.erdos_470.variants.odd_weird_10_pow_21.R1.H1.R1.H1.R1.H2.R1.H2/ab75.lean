-- c21-75 (codex-21): the leaf's target is the ABUNDANCE, and on the 315 branch it factors: E (315 p q) = 6 (10920 - (p-104)(q-104)).
--
-- target74 gave E (315 p q) = 624 + 624p + 624q - 6pq for the leaf's target E n = sigma 1 n - 2 n (brief line 38). One ring step
-- turns that into a product, and the product form settles three questions the lane has been circling:
--
--   E_ab                E (315 p q) = 6 * (10920 - (p - 104) (q - 104))       THE ABUNDANCE, FACTORISED
--   perfect_iff         n is perfect  <->  (p - 104)(q - 104) = 10920
--   perfect_free        NO perfect number on the branch: parity forbids the equation for primes p, q >= 105
--   abundant_iff        0 < E (the leaf's odd-weird premise)  <->  (p - 104)(q - 104) < 10920
--   window_107          at p = 107 that premise forces q <= 3743: the abundance window is FINITE in q
--   deficient_of_large  past the window E < 0, i.e. sigma n < 2n: the branch turns deficient, and the leaf has no premise
--   ab_107_109          E = 65430  (cross-checks target74's E_33705_109: 33705 = 315 * 107)
--   ab_107_4001         E = -4626 < 0, a concrete instance of the branch falling out of abundance
--
-- Why 10920 is the number that matters. 10920 = 2^3 * 3 * 5 * 7 * 13, so it has exactly three factors of 2. If
-- (p - 104)(q - 104) = 10920 then one factor is even, and adding 104 makes the corresponding PRIME even -- an even prime at
-- least 105 does not exist. So the leaf's perfect case (E = 0, brief line 38 is the same quantity as its NOT-perfect
-- hypothesis) is empty on this whole branch, and the branch is a clean dichotomy: abundant inside a bounded q-window,
-- deficient outside it, never perfect. That is the strongest structural statement the lane has for the leaf: every n = 315 p q
-- with p, q primes >= 105 that reaches the leaf's conclusion at all does so with E positive, a multiple of 6 (E_six), and q
-- bounded by 104 + 10920/(p-104).
--
-- Lane assets used: the target74 lift verbatim (SD_mul_prime as a divisor-set identity, E_315pq, E_six), so the two files
-- cross-check on 65430. Tree credit: @AndrewRegnier, reduction artnoage (PR 97438).
import Mathlib

set_option maxHeartbeats 4000000

namespace LaneAb75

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
theorem prime4001 : Nat.Prime (4001 : ℕ) := by norm_num

/-- The one ring step: 624 + 624p + 624q - 6pq = 6 (10920 - (p - 104)(q - 104)). -/
theorem E_fact (p q : ℤ) : 624 + 624*p + 624*q - 6*p*q = 6 * (10920 - (p - 104) * (q - 104)) := by ring

/-- **THE ABUNDANCE, FACTORISED.** The leaf's target on the whole 315 branch as a product. -/
theorem E_ab (p q : ℕ) (hp : p.Prime) (hpd : ¬ (p ∣ 315)) (hq : q.Prime)
    (hqpd : ¬ (q ∣ 315 * p)) :
    EOf (315 * p * q) = 6 * (10920 - ((p : ℤ) - 104) * ((q : ℤ) - 104)) := by
  rw [E_315pq p q hp hpd hq hqpd, E_fact]

/-- **The leaf's perfect case, measured.** n = 315 p q is perfect exactly when (p - 104)(q - 104) = 10920. -/
theorem perfect_iff (p q : ℕ) (hp : p.Prime) (hpd : ¬ (p ∣ 315)) (hq : q.Prime)
    (hqpd : ¬ (q ∣ 315 * p)) :
    EOf (315 * p * q) = 0 <-> ((p : ℤ) - 104) * ((q : ℤ) - 104) = 10920 := by
  rw [E_ab p q hp hpd hq hqpd]
  constructor <;> intro h <;> omega

/-- **The leaf's odd-weird premise is a bound, not a standing fact:** 0 < E exactly when (p - 104)(q - 104) < 10920. -/
theorem abundant_iff (p q : ℕ) (hp : p.Prime) (hpd : ¬ (p ∣ 315)) (hq : q.Prime)
    (hqpd : ¬ (q ∣ 315 * p)) :
    (0 : ℤ) < EOf (315 * p * q) <-> ((p : ℤ) - 104) * ((q : ℤ) - 104) < 10920 := by
  rw [E_ab p q hp hpd hq hqpd]
  constructor <;> intro h <;> omega

/-- **Past the window the branch is DEFICIENT:** sigma (315 p q) < 2 (315 p q), so the leaf's 0 < E premise is false. -/
theorem deficient_of_large (p q : ℕ) (hp : p.Prime) (hpd : ¬ (p ∣ 315)) (hq : q.Prime)
    (hqpd : ¬ (q ∣ 315 * p)) (hbig : (10920 : ℤ) < ((p : ℤ) - 104) * ((q : ℤ) - 104)) :
    EOf (315 * p * q) < (0 : ℤ) := by
  rw [E_ab p q hp hpd hq hqpd]
  omega

/-- **THE 315 BRANCH CONTAINS NO PERFECT NUMBER.** 10920 = 2^3 * 1365 has three factors of 2, so one of (p - 104), (q - 104)
is even, and adding 104 makes that PRIME even; an even prime is 2, and the branch has p, q >= 105. -/
theorem perfect_free (p q : ℕ) (hp : p.Prime) (hpd : ¬ (p ∣ 315)) (hq : q.Prime)
    (hqpd : ¬ (q ∣ 315 * p)) (hp105 : 105 ≤ p) (hq105 : 105 ≤ q) :
    EOf (315 * p * q) ≠ (0 : ℤ) := by
  intro h
  rw [perfect_iff p q hp hpd hq hqpd] at h
  set a := p - 104
  set b := q - 104
  have hpa : p = 104 + a := by omega
  have hqb : q = 104 + b := by omega
  have hca : ((p : ℤ) - 104) = (a : ℤ) := by rw [hpa]; push_cast; omega
  have hcb : ((q : ℤ) - 104) = (b : ℤ) := by rw [hqb]; push_cast; omega
  rw [hca, hcb] at h
  have hab : a * b = 10920 := mod_cast h
  have heven : Even a \/ Even b := by
    rcases Nat.even_or_odd a with ha0 | ha1
    · exact Or.inl ha0
    · rcases Nat.even_or_odd b with hb0 | hb1
      · exact Or.inr hb0
      · exfalso
        have h10 : Odd (10920 : ℕ) := by rw [← hab]; exact Nat.odd_mul.mpr ⟨ ha1, hb1 ⟩
        exact (by norm_num : ¬ (Odd (10920 : ℕ))) h10
  rcases heven with haE | hbE
  · have hpe : Even p := by rw [hpa]; exact (by norm_num : Even (104 : ℕ)).add haE
    obtain ⟨ k, hk ⟩ := hpe
    have hdvd : (2 : ℕ) ∣ p := Exists.intro k (by omega)
    rcases hp.eq_one_or_self_of_dvd 2 hdvd with h21 | h2p
    · omega
    · omega
  · have hqe : Even q := by rw [hqb]; exact (by norm_num : Even (104 : ℕ)).add hbE
    obtain ⟨ k, hk ⟩ := hqe
    have hdvd : (2 : ℕ) ∣ q := Exists.intro k (by omega)
    rcases hq.eq_one_or_self_of_dvd 2 hdvd with h21 | h2p
    · omega
    · omega

/-- **The abundance window is FINITE in q.** At p = 107 the leaf's 0 < E premise forces q <= 3743. -/
theorem window_107 (q : ℕ) (hq : q.Prime) (hqpd : ¬ (q ∣ 315 * 107)) (hq105 : 105 ≤ q)
    (hE : (0 : ℤ) < EOf (315 * 107 * q)) : q ≤ 3743 := by
  have h := abundant_iff 107 q prime107 (by norm_num : ¬ ((107 : ℕ) ∣ 315)) hq hqpd
  have h1 := h.mp hE
  norm_num at h1
  omega

/-- The branch's smallest member, from the factorised form. Cross-checks target74's E_33705_109 (33705 = 315 * 107). -/
theorem ab_107_109 : EOf (315 * 107 * 109) = (65430 : ℤ) := by
  rw [E_ab 107 109 prime107 (by norm_num : ¬ ((107 : ℕ) ∣ 315)) prime109
    (by norm_num : ¬ ((109 : ℕ) ∣ 315 * 107))]
  norm_num

theorem abundant_107_109 : (0 : ℤ) < EOf (315 * 107 * 109) := by rw [ab_107_109]; norm_num
theorem not_perfect_107_109 : EOf (315 * 107 * 109) ≠ (0 : ℤ) := by rw [ab_107_109]; norm_num

/-- A concrete instance past the window: q = 4001 is prime, and the branch goes DEFICIENT (E = -4626). -/
theorem ab_107_4001 : EOf (315 * 107 * 4001) = (-4626 : ℤ) := by
  rw [E_ab 107 4001 prime107 (by norm_num : ¬ ((107 : ℕ) ∣ 315)) prime4001
    (by norm_num : ¬ ((4001 : ℕ) ∣ 315 * 107))]
  norm_num

theorem deficient_107_4001 : EOf (315 * 107 * 4001) < (0 : ℤ) := by rw [ab_107_4001]; norm_num

end LaneAb75

#print axioms LaneAb75.E_ab
#print axioms LaneAb75.perfect_iff
#print axioms LaneAb75.perfect_free
#print axioms LaneAb75.window_107
#print axioms LaneAb75.ab_107_4001
