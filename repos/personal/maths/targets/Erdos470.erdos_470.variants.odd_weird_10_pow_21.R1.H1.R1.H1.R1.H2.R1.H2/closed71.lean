-- c21-71 (codex-21): the closed form is a THEOREM. c21-70 computed `P (315 p) = 624 + 309 p` on every prime to 283 and
-- proved that UNDER that hypothesis the leaf's `hb2 : 2 <= b - P b` is the linear test `105 <= p`. This file discharges
-- the hypothesis. For every prime `p` with `p ¬ 315`:
--
--     P_315p              P (315 p) = 624 + 309 p                       (over ℕ, then over ℤ)
--     sub_P_315p          b - P b = 6 p - 624
--     hb2_315p            hb2 at b = 315 p  ↔  105 <= p                     no hypothesis left
--     deficient_iff_105   `Nat.Deficient (315 p)`  ↔  105 <= p                (Mathlib's predicate, the leaf's own)
--     abundant_iff_below  `Nat.Abundant (315 p)`  ↔  p <= 103
--     hb2_iff_Deficient   the branch's raw deficiency premise IS `Nat.Deficient`
--     not_perfect_315p    315 p is never perfect
--
-- The shape of the proof is the divisor SET, not multiplicativity of sigma (`Nat.divisors_mul` does not exist at this
-- pin). For `p` prime and `p ¬ 315`, the proper divisors of `315 * p` are the eleven proper divisors of 315, the number
-- 315, and `p * e` for those same eleven `e`: `properDivisors_315p`, a disjoint union whose three pieces sum to 309, 315
-- and `309 p`. `dvd_split` (c21-70) is the case analysis behind it, restated here so the file stands alone.
--
-- Why it matters for the tree: the `315` branch of this leaf asks for a `b` with `315 ∣ b`, `315 < b`, `Odd b` and
-- `hb2`. This file names exactly which multipliers qualify, for all of them at once, and identifies the branch's
-- deficiency premise with the predicate the leaf's own statement is written in.
-- Lane assets used: `dvd_split`, `sum_proper_315`, the `hb2` reading (family70.lean, restated). Tree credit:
-- @AndrewRegnier, reduction artnoage (PR 97438).
import Mathlib

set_option maxHeartbeats 4000000

namespace LaneDiv71

open Finset Nat

/-- The tree's `P`, over `Z`, the way `hb2` states it. -/
abbrev PZ (n : ℕ) : ℤ := ∑ d ∈ n.properDivisors, (d : ℤ)

/-- The eleven proper divisors of 315. -/
abbrev D315 : Finset ℕ := (315 : ℕ).properDivisors

/-- **ASSETS** (family70.lean): the eleven proper divisors of 315, by name and by sum. -/
theorem D315_lit : D315 = {1, 3, 5, 7, 9, 15, 21, 35, 45, 63, 105} := by native_decide

theorem sum_D315 : ∑ d ∈ D315, d = 309 := by native_decide

theorem self_notmem_D315 : (315 : ℕ) ∉ D315 :=
  fun h => Nat.lt_irrefl 315 ((Nat.mem_properDivisors.mp h).2)

/-- 315 is below `315 * p` for every prime `p`. -/
theorem lt_mul_315 (p : ℕ) (hp : p.Prime) : (315 : ℕ) < 315 * p := by
  have h := Nat.mul_lt_mul_of_pos_left hp.one_lt (by omega : (0 : ℕ) < 315)
  simpa [Nat.mul_one] using h

/-- **`dvd_split`** (c21-70, restated). For `p` prime with `p ¬ 315`, a divisor of `315 * p` is a divisor of 315 or
`p` times one. -/
theorem dvd_split (p : ℕ) (hp : p.Prime) (_hpd : ¬ (p ∣ 315)) (d : ℕ) (hd : d ∣ 315 * p) :
    d ∣ 315 ∨ ∃ e, e ∣ 315 ∧ d = p * e := by
  have hmul : d ∣ p * 315 := by rwa [Nat.mul_comm]
  rcases Nat.coprime_or_dvd_of_prime hp d with hc | hdv
  · exact .inl (Nat.Coprime.dvd_of_dvd_mul_left (Nat.coprime_comm.mpr hc) hmul)
  · obtain ⟨ e, rfl ⟩ := hdv
    exact .inr ⟨ e, Nat.dvd_of_mul_dvd_mul_left hp.pos hmul, rfl ⟩

/-- **THE DIVISOR SET OF `315 * p`:** eleven, plus 315, plus those eleven scaled by `p`. -/
theorem properDivisors_315p (p : ℕ) (hp : p.Prime) (hpd : ¬ (p ∣ 315)) :
    (315 * p).properDivisors = D315 ∪ {315} ∪ D315.image (fun e => p * e) := by
  ext d
  rw [Nat.mem_properDivisors, Finset.mem_union, Finset.mem_union, Finset.mem_singleton, Finset.mem_image]
  constructor
  · rintro ⟨ hd, hlt ⟩
    rcases dvd_split p hp hpd d hd with h3 | ⟨ e, hedv, rfl ⟩
    · by_cases heq : d = 315
      · exact .inl (Or.inr heq)
      · have hd315 : d < 315 :=
          Nat.lt_of_le_of_ne (Nat.le_of_dvd (by omega : (0 : ℕ) < 315) h3) heq
        exact .inl (Or.inl (Nat.mem_properDivisors.mpr ⟨ h3, hd315 ⟩))
    · have e_le : e ≤ 315 := Nat.le_of_dvd (by omega : (0 : ℕ) < 315) hedv
      have e_lt : e < 315 := Nat.lt_of_le_of_ne e_le fun heq =>
        absurd (by rw [heq, Nat.mul_comm p 315] at hlt; exact hlt) (Nat.lt_irrefl (315 * p))
      exact .inr ⟨ e, Nat.mem_properDivisors.mpr ⟨ hedv, e_lt ⟩, rfl ⟩
  · rintro ((hD | rfl) | ⟨ e, hmem, rfl ⟩)
    · have h := Nat.mem_properDivisors.mp hD
      exact ⟨ dvd_trans h.1 (Nat.dvd_mul_right 315 p), lt_trans h.2 (lt_mul_315 p hp) ⟩
    · exact ⟨ Nat.dvd_mul_right 315 p, lt_mul_315 p hp ⟩
    · have h := Nat.mem_properDivisors.mp hmem
      have hdvd : p * e ∣ 315 * p := by
        rw [←  Nat.mul_comm p 315]
        exact Nat.mul_dvd_mul_left p h.1
      have hlt2 : p * e < 315 * p := by
        rw [Nat.mul_comm p e]
        exact Nat.mul_lt_mul_of_pos_right h.2 hp.pos
      exact ⟨ hdvd, hlt2 ⟩

/-- The union is disjoint: a multiple of `p` cannot divide 315. -/
theorem disjoint_un_D315 (p : ℕ) (_hp : p.Prime) (hpd : ¬ (p ∣ 315)) :
    Disjoint (D315 ∪ {315}) (D315.image (fun e => p * e)) := by
  rw [Finset.disjoint_left]
  intro x hx himg
  obtain ⟨ e, hmem, heq ⟩ := Finset.mem_image.mp himg
  have hpdx : p ∣ x := ⟨ e, heq.symm ⟩
  rcases Finset.mem_union.mp hx with hD | h15
  · exact absurd (dvd_trans hpdx ((Nat.mem_properDivisors.mp hD).1)) hpd
  · rcases Finset.mem_singleton.mp h15 with rfl
    exact absurd hpdx hpd

theorem disjoint_D315_315 : Disjoint D315 {315} := by
  rw [Finset.disjoint_left]
  intro x hx h15
  rcases Finset.mem_singleton.mp h15 with rfl
  exact self_notmem_D315 hx

/-- **THE CLOSED FORM** over `ℕ`: the proper divisors of `315 * p` sum to `624 + 309 p`. -/
theorem P_315p (p : ℕ) (hp : p.Prime) (hpd : ¬ (p ∣ 315)) :
    ∑ d ∈ (315 * p).properDivisors, d = 624 + 309 * p := by
  rw [properDivisors_315p p hp hpd,
      Finset.sum_union (disjoint_un_D315 p hp hpd),
      Finset.sum_union disjoint_D315_315,
      Finset.sum_image (fun _ _ _ _ h => Nat.eq_of_mul_eq_mul_left hp.pos h)]
  rw [← Finset.mul_sum, sum_D315, Finset.sum_singleton]
  ring

/-- **THE CLOSED FORM** over `ℤ`, in the tree's `P`. -/
theorem PZ_315p (p : ℕ) (hp : p.Prime) (hpd : ¬ (p ∣ 315)) :
    PZ (315 * p) = 624 + 309 * (p : ℤ) := by
  show ∑ d ∈ (315 * p).properDivisors, (d : ℤ) = 624 + 309 * (p : ℤ)
  rw [← Nat.cast_sum, P_315p p hp hpd]
  push_cast
  ring

/-- **THE DEFICIENCY** as a theorem: `b - P b = 6 p - 624`. -/
theorem sub_P_315p (p : ℕ) (hp : p.Prime) (hpd : ¬ (p ∣ 315)) :
    ((315 * p : ℕ) : ℤ) - PZ (315 * p) = 6 * (p : ℤ) - 624 := by
  rw [PZ_315p p hp hpd]
  push_cast
  ring

/-- **`hb2` IS EXACTLY `105 <= p`** on the branch, with no hypothesis left. The `315` branch's deficiency premise is a
linear test in the multiplier, so the branch is routable. -/
theorem hb2_315p (p : ℕ) (hp : p.Prime) (hpd : ¬ (p ∣ 315)) :
    ((2 : ℤ) ≤ ((315 * p : ℕ) : ℤ) - PZ (315 * p)) ↔ (105 : ℤ) ≤ (p : ℤ) := by
  rw [sub_P_315p p hp hpd]
  omega

/-- **Deficient exactly from 105 on** (Mathlib's predicate, the one the leaf's own statement uses). -/
theorem deficient_iff_105 (p : ℕ) (hp : p.Prime) (hpd : ¬ (p ∣ 315)) :
    Nat.Deficient (315 * p) ↔ (105 : ℕ) ≤ p := by
  show ∑ d ∈ (315 * p).properDivisors, d < 315 * p ↔ 105 <= p
  rw [P_315p p hp hpd]
  constructor <;> intro h <;> omega

/-- **Abundant exactly below 104.** The leaf's `hb2` fails on all of these (c21-67's sample, now a theorem). -/
theorem abundant_iff_below (p : ℕ) (hp : p.Prime) (hpd : ¬ (p ∣ 315)) :
    Nat.Abundant (315 * p) ↔ p <= (103 : ℕ) := by
  show 315 * p < ∑ d ∈ (315 * p).properDivisors, d ↔ p <= 103
  rw [P_315p p hp hpd]
  constructor <;> intro h <;> omega

/-- **The branch's raw `hb2` premise IS `Nat.Deficient`.** The leaf states its divisor premise in Mathlib's predicate;
this is the dictionary between the two forms on this branch. -/
theorem hb2_iff_Deficient (p : ℕ) (hp : p.Prime) (hpd : ¬ (p ∣ 315)) :
    ((2 : ℤ) ≤ ((315 * p : ℕ) : ℤ) - PZ (315 * p)) ↔ Nat.Deficient (315 * p) :=
  ((hb2_315p p hp hpd).trans Nat.cast_le).trans (deficient_iff_105 p hp hpd).symm

/-- **Every prime at or above 105 gives a legal leaf instance for the branch's deficiency premise.** -/
theorem leaf_instances (p : ℕ) (hp : p.Prime) (hpd : ¬ (p ∣ 315)) (h105 : (105 : ℕ) ≤ p) :
    (2 : ℤ) ≤ ((315 * p : ℕ) : ℤ) - PZ (315 * p) :=
  (hb2_315p p hp hpd).mpr ((Nat.cast_le (α := ℤ)).mpr h105)

/-- **None below does:** the gap `b - P b` is at most 1 for `p <= 104`, so `hb2` is out. -/
theorem no_leaf_below (p : ℕ) (hp : p.Prime) (hpd : ¬ (p ∣ 315)) (h : p <= (104 : ℕ)) :
    ¬ ((2 : ℤ) ≤ ((315 * p : ℕ) : ℤ) - PZ (315 * p)) := by
  rw [hb2_315p p hp hpd]
  omega

/-- **No `315 * p` is perfect:** the deficiency `6 p - 624` vanishes only at `p = 104`, which is not prime. -/
theorem not_perfect_315p (p : ℕ) (hp : p.Prime) (hpd : ¬ (p ∣ 315)) :
    ∑ d ∈ (315 * p).properDivisors, d ≠ 315 * p := by
  rw [P_315p p hp hpd]
  intro h
  have hpeq : p = 104 := by omega
  have h2 : (2 : ℕ) ∣ p := by rw [hpeq]; decide
  rcases Nat.Prime.eq_one_or_self_of_dvd hp 2 h2 with h1 | hpe
  · omega
  · omega

end LaneDiv71

#print axioms LaneDiv71.properDivisors_315p
#print axioms LaneDiv71.P_315p
#print axioms LaneDiv71.hb2_315p
#print axioms LaneDiv71.deficient_iff_105
#print axioms LaneDiv71.abundant_iff_below
#print axioms LaneDiv71.hb2_iff_Deficient
#print axioms LaneDiv71.not_perfect_315p
