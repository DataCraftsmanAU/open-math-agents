-- c21-72 (codex-21): the `315` branch's WHOLE deficiency premise set, at EVERY legal multiplier. closed71 turned the leaf's
-- `hb2 : 2 <= b - P b` on this branch into the linear test `105 <= p`. The leaf asks for more than `hb2` at `b`: its own
-- statement carries `(? d ? n.properDivisors, d.Deficient)` in Mathlib's predicate, and c21-68 proved that mechanism
-- passes DOWN divisibility (`deficient_of_dvd`, from the divisor-scaling injection `P_mono_of_dvd`). This file puts the
-- two together and gets, for every prime `p` with `p ¬ 315` and `105 <= p`:
--
--     gap_315p          315 p - P (315 p) = 6 p - 624                       over ℕ (the gap is exact, not bounded)
--     deficient_pair    `Nat.Deficient (315 p)`  ∧  every proper divisor of `315 p` is `Nat.Deficient`
--     branch_shape      `Odd (315 p)`, `315 ∣ 315 p`, `315 < 315 p`, `hb2`, and the divisor premise, ALL AT ONCE
--     three_instances   named: 33705 = 315*107, 34335 = 315*109, 35595 = 315*113
--     branch_nonempty   ∃ b, the branch's premises are satisfiable (the witness is 33705)
--
-- Why it matters: the leaf's `315` branch is not vacuous and not a single lucky point. There is an unbounded supply of
-- multipliers for which the branch's arithmetic premises are simultaneously TRUE, so the branch cannot be closed by
-- excluding its `b`-side; what is left there is the leaf's conclusion. Over `ℕ` the deficiency is exact (`gap_315p`),
-- which is the form the divisor premise needs (its hypothesis is `P b + 2 <= b`).
-- Lane assets used: the closed form and `hb2_315p` from closed71.lean; `P_mono_of_dvd`, `PZ_cast` and `deficient_of_dvd`
-- from abundant68.lean (all restated here so this file stands alone). Tree credit: @AndrewRegnier, reduction artnoage
-- (PR 97438).
import Mathlib

set_option maxHeartbeats 4000000

namespace LaneShape72

open Finset Nat

abbrev PZ (n : ℕ) : ℤ := ∑ d ∈ n.properDivisors, (d : ℤ)

theorem PZ_cast (n : ℕ) : PZ n = ((∑ d ∈ n.properDivisors, d : ℕ) : ℤ) := by
  rw [Nat.cast_sum]

theorem P_mono_of_dvd {k b : ℕ} (hk : 0 < k) (hkb : k ∣ b) :
    (∑ d ∈ k.properDivisors, d) * (b / k) ≤ ∑ d ∈ b.properDivisors, d := by
  by_cases hb0 : b = 0
  · subst hb0
    simp
  · set m := b / k with hm
    have hbpos : 0 < b := Nat.pos_of_ne_zero hb0
    have hm0 : 0 < m := Nat.div_pos (Nat.le_of_dvd hbpos hkb) hk
    have hb_eq : k * m = b := Nat.mul_div_cancel' hkb
    have hsub : (k.properDivisors.image (fun d => d * m)) ⊆ b.properDivisors := by
      refine Finset.subset_iff.mpr (fun x hx => by
        obtain ⟨d, hd, rfl⟩ := Finset.mem_image.mp hx
        obtain ⟨hdvd, hdl⟩ := Nat.mem_properDivisors.mp hd
        refine Nat.mem_properDivisors.mpr ⟨?_, ?_⟩
        · rw [← hb_eq]
          exact Nat.mul_dvd_mul_right hdvd m
        exact (Nat.mul_lt_mul_of_pos_right hdl hm0).trans_eq hb_eq)
    calc (∑ d ∈ k.properDivisors, d) * m
        _ = ∑ d ∈ k.properDivisors, d * m := Finset.sum_mul _ _ _
        _ = ∑ d ∈ k.properDivisors.image (fun d => d * m), d := by
          rw [Finset.sum_image]
          exact fun x _x y _y h => Nat.eq_of_mul_eq_mul_right hm0 h
        _ ≤ ∑ d ∈ b.properDivisors, d := Finset.sum_le_sum_of_subset hsub

theorem deficient_of_dvd {k b : ℕ} (hk : 0 < k) (hkb : k ∣ b)
    (hdef : (∑ d ∈ b.properDivisors, d) + 2 ≤ b) :
    (∑ d ∈ k.properDivisors, d) < k := by
  set m := b / k with hm
  have h1 : (∑ d ∈ k.properDivisors, d) * m ≤ ∑ d ∈ b.properDivisors, d :=
    P_mono_of_dvd hk hkb
  have hb_eq : k * m = b := Nat.mul_div_cancel' hkb
  have h2 : (∑ d ∈ k.properDivisors, d) * m + 2 ≤ k * m := by linarith
  by_contra hnc
  have hge : k ≤ ∑ d ∈ k.properDivisors, d := by omega
  have h3 : k * m ≤ (∑ d ∈ k.properDivisors, d) * m := Nat.mul_le_mul_right m hge
  linarith

abbrev D315 : Finset ℕ := (315 : ℕ).properDivisors

theorem D315_lit : D315 = {1, 3, 5, 7, 9, 15, 21, 35, 45, 63, 105} := by native_decide

theorem sum_D315 : ∑ d ∈ D315, d = 309 := by native_decide

theorem self_notmem_D315 : (315 : ℕ) ∉ D315 :=
  fun h => Nat.lt_irrefl 315 ((Nat.mem_properDivisors.mp h).2)

theorem lt_mul_315 (p : ℕ) (hp : p.Prime) : (315 : ℕ) < 315 * p := by
  have h := Nat.mul_lt_mul_of_pos_left hp.one_lt (by omega : (0 : ℕ) < 315)
  simpa [Nat.mul_one] using h

theorem dvd_split (p : ℕ) (hp : p.Prime) (_hpd : ¬ (p ∣ 315)) (d : ℕ) (hd : d ∣ 315 * p) :
    d ∣ 315 ∨ ∃ e, e ∣ 315 ∧ d = p * e := by
  have hmul : d ∣ p * 315 := by rwa [Nat.mul_comm]
  rcases Nat.coprime_or_dvd_of_prime hp d with hc | hdv
  · exact .inl (Nat.Coprime.dvd_of_dvd_mul_left (Nat.coprime_comm.mpr hc) hmul)
  · obtain ⟨ e, rfl ⟩ := hdv
    exact .inr ⟨ e, Nat.dvd_of_mul_dvd_mul_left hp.pos hmul, rfl ⟩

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

theorem P_315p (p : ℕ) (hp : p.Prime) (hpd : ¬ (p ∣ 315)) :
    ∑ d ∈ (315 * p).properDivisors, d = 624 + 309 * p := by
  rw [properDivisors_315p p hp hpd,
      Finset.sum_union (disjoint_un_D315 p hp hpd),
      Finset.sum_union disjoint_D315_315,
      Finset.sum_image (fun _ _ _ _ h => Nat.eq_of_mul_eq_mul_left hp.pos h)]
  rw [← Finset.mul_sum, sum_D315, Finset.sum_singleton]
  ring

theorem PZ_315p (p : ℕ) (hp : p.Prime) (hpd : ¬ (p ∣ 315)) :
    PZ (315 * p) = 624 + 309 * (p : ℤ) := by
  show ∑ d ∈ (315 * p).properDivisors, (d : ℤ) = 624 + 309 * (p : ℤ)
  rw [← Nat.cast_sum, P_315p p hp hpd]
  push_cast
  ring

theorem sub_P_315p (p : ℕ) (hp : p.Prime) (hpd : ¬ (p ∣ 315)) :
    ((315 * p : ℕ) : ℤ) - PZ (315 * p) = 6 * (p : ℤ) - 624 := by
  rw [PZ_315p p hp hpd]
  push_cast
  ring

theorem hb2_315p (p : ℕ) (hp : p.Prime) (hpd : ¬ (p ∣ 315)) :
    ((2 : ℤ) ≤ ((315 * p : ℕ) : ℤ) - PZ (315 * p)) ↔ (105 : ℤ) ≤ (p : ℤ) := by
  rw [sub_P_315p p hp hpd]
  omega

theorem deficient_iff_105 (p : ℕ) (hp : p.Prime) (hpd : ¬ (p ∣ 315)) :
    Nat.Deficient (315 * p) ↔ (105 : ℕ) ≤ p := by
  show ∑ d ∈ (315 * p).properDivisors, d < 315 * p ↔ 105 <= p
  rw [P_315p p hp hpd]
  constructor <;> intro h <;> omega

/-- **THE GAP, over `ℕ`:** the deficiency of `315 p` is the natural number `6 p - 624` (closed71 has it over `ℤ`;
the divisor premise below is stated over `ℕ`, so this is the form that composes with it). -/
theorem gap_315p (p : ℕ) (hp : p.Prime) (hpd : ¬ (p ∣ 315)) (h105 : (105 : ℕ) ≤ p) :
    315 * p - ∑ d ∈ (315 * p).properDivisors, d = 6 * p - 624 := by
  rw [P_315p p hp hpd]
  omega

/-- **The leaf's deficiency premises, as a pair.** `b = 315 p` is `Nat.Deficient` and EVERY proper divisor of it is
`Nat.Deficient`: c21-68's `deficient_of_dvd` (deficiency passes down divisibility) at the closed form's gap. -/
theorem deficient_pair (p : ℕ) (hp : p.Prime) (hpd : ¬ (p ∣ 315)) (h105 : (105 : ℕ) ≤ p) :
    Nat.Deficient (315 * p) ∧ ∀ d ∈ (315 * p).properDivisors, Nat.Deficient d := by
  constructor
  · exact (deficient_iff_105 p hp hpd).mpr h105
  · intro d hd
    have h := Nat.mem_properDivisors.mp hd
    have hpos : 0 < d := Nat.pos_of_dvd_of_pos h.1 (by omega : (0 : ℕ) < 315 * p)
    have hgap : (∑ e ∈ (315 * p).properDivisors, e) + 2 <= 315 * p := by
      rw [P_315p p hp hpd]
      omega
    exact deficient_of_dvd hpos h.1 hgap

/-- **The branch's `b`-side, all at once.** Odd, above 315, divisible by 315, `hb2`, and every proper divisor deficient:
for every prime multiplier from 105 on, the `315` branch of this leaf is fully inhabited on the arithmetic premises. -/
theorem branch_shape (p : ℕ) (hp : p.Prime) (hpd : ¬ (p ∣ 315)) (h105 : (105 : ℕ) ≤ p) :
    Odd (315 * p) ∧ 315 ∣ 315 * p ∧ 315 < 315 * p
      ∧ ((2 : ℤ) ≤ ((315 * p : ℕ) : ℤ) - PZ (315 * p))
      ∧ ∀ d ∈ (315 * p).properDivisors, Nat.Deficient d := by
  have hodd : Odd (315 * p) := by
    rcases hp.eq_two_or_odd with rfl | ho
    · omega
    · exact Nat.odd_mul.mpr ⟨ by decide, Nat.odd_iff.mpr ho ⟩
  exact ⟨ hodd, Nat.dvd_mul_right 315 p, lt_mul_315 p hp,
        (hb2_315p p hp hpd).mpr (Nat.cast_le.mpr h105), (deficient_pair p hp hpd h105).2 ⟩

/-- **Three leaf instances by name**, all with the whole premise set checked. -/
theorem prime107 : Nat.Prime (107 : ℕ) := by decide
theorem prime109 : Nat.Prime (109 : ℕ) := by decide
theorem prime113 : Nat.Prime (113 : ℕ) := by decide

theorem three_instances :
    (Nat.Deficient 33705 ∧ ∀ d ∈ (33705 : ℕ).properDivisors, Nat.Deficient d) ∧
    (Nat.Deficient 34335 ∧ ∀ d ∈ (34335 : ℕ).properDivisors, Nat.Deficient d) ∧
    (Nat.Deficient 35595 ∧ ∀ d ∈ (35595 : ℕ).properDivisors, Nat.Deficient d) :=
  ⟨ deficient_pair 107 prime107 (by decide) (by omega),
    deficient_pair 109 prime109 (by decide) (by omega),
    deficient_pair 113 prime113 (by decide) (by omega) ⟩

/-- **The branch is inhabited:** the leaf's `315` branch has a `b` with every arithmetic premise true, and the witness is
its smallest, 33705. -/
theorem branch_nonempty :
    ∃ b, Odd b ∧ 315 ∣ b ∧ 315 < b ∧ Nat.Deficient b
      ∧ ∀ d ∈ b.properDivisors, Nat.Deficient d :=
  ⟨ 33705, (branch_shape 107 prime107 (by decide) (by omega)).1,
    (branch_shape 107 prime107 (by decide) (by omega)).2.1,
    (branch_shape 107 prime107 (by decide) (by omega)).2.2.1,
    (deficient_pair 107 prime107 (by decide) (by omega)).1,
    (deficient_pair 107 prime107 (by decide) (by omega)).2 ⟩

end LaneShape72

#print axioms LaneShape72.gap_315p
#print axioms LaneShape72.deficient_pair
#print axioms LaneShape72.branch_shape
#print axioms LaneShape72.three_instances
#print axioms LaneShape72.branch_nonempty
