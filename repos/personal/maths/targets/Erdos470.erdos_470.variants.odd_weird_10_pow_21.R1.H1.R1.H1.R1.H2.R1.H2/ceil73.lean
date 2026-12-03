-- c21-73 (codex-21): the coverage ladder's TOP IS THE CEILING, for every order of rungs and every choice of subsets.
--
-- ladder66 built coverage of [3, 306] from the divisors of 315 and cover69 ran the ladder on to P - 3 = 33684 at
-- b = 33705, stopping because the ladder set IS the whole proper-divisor set. family70 proved that for p >= 311 the
-- SORTED order stalls at 310, which invites the question this file answers: is that wall a defect of the ordering, so a
-- cleverer order of rungs buys more? It is not. The ceiling is P - 3 for EVERY order, because one value is missing from
-- the subset sums of the divisor set, and that value is P - 2:
--
--     two_not_subsum        2 is not a sum of DISTINCT divisors of an odd number (each is 1 or at least 3)
--     sub2_not_subsum       P - 2 is not a sum of distinct proper divisors of 315 p
--     sub1_is_subsum        P - 1 IS one (drop 1)        sub3_is_subsum   P - 3 IS one (drop 3)
--     no_cover_at_P_minus_2 CoveredOn (315 p).properDivisors (P - 2) is FALSE
--     ceiling               any N with CoveredOn (315 p).properDivisors N obeys N <= P - 3
--     leaf_forces_L_ge_3    the leaf's own coverage premise (brief line 46) is FALSE at L = 1 and L = 2
--     ceiling_33705         the certificate: at b = 33705 the ladder's top 33684 is optimal, 33685 is not covered
--
-- Why it matters for the tree: the leaf asks for coverage of the window [L, P - L] (line 46), sized by line 44 with
-- 1 <= L, and this lane's ladders are built for L = 3. The file closes the two ends together. L = 1 and L = 2 are not
-- merely unproven on the 315 branch, they are FALSE for every member of the family, because P - 2 lies inside the window
-- and is not a subsum. So L >= 3 is forced, and the ladder's P - 3 is the same ceiling seen from the other side.
--
-- Lane assets used: CoveredOn from cover69.lean, and the closed form P (315 p) = 624 + 309 p with its divisor-set proof
-- from closed71.lean (restated here so the file stands alone over Mathlib). Tree credit: @AndrewRegnier, reduction
-- artnoage (PR 97438).
import Mathlib

set_option maxHeartbeats 4000000

namespace LaneCeil73

open Finset Nat

def CoveredOn (D : Finset ℕ) (N : ℤ) : Prop :=
  ∀ y : ℤ, (3 : ℤ) ≤ y → y ≤ N → ∃ s ⊆ D, ∑ d ∈ s, (d : ℤ) = y

abbrev PZ (n : ℕ) : ℤ := ∑ d ∈ n.properDivisors, (d : ℤ)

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

-- **An odd number's divisors are odd.** The leaf's ⟨Odd n⟩ premise reaches every divisor of ⟨n⟩. --
theorem odd_divisor_of_odd {m d : ℕ} (hd : d ∣ m) (hm : Odd m) : Odd d :=
  (Nat.odd_mul.mp (by rw [Nat.mul_div_cancel' hd]; exact hm)).1

---- **⟨2⟩ is not a sum of DISTINCT divisors of an odd number.** Each divisor is odd, so each is ⟨1⟩ or at
-- least ⟨3⟩: a set with nothing at ⟨3⟩ or above sits inside {1}, which sums to at most ⟨1⟩, and one
-- element at ⟨3⟩ or above already overshoots ⟨2⟩. This one fact is the wall under the ladder.
theorem two_not_subsum {m : ℕ} (hm : Odd m) :
    ¬ ∃ s ⊆ m.properDivisors, ∑ d ∈ s, (d : ℤ) = 2 := by
  rintro ⟨ s, hs, hsum ⟩
  have hm0 : (0 : ℕ) < m := by
    obtain ⟨ k, rfl ⟩ := hm
    omega
  have hcase : ∀ d ∈ s, (d : ℤ) = 1 ∨ (3 : ℤ) ≤ (d : ℤ) := by
    intro d hd
    have hdvd : d ∣ m := (Nat.mem_properDivisors.mp (hs hd)).1
    have hmod : d % 2 = 1 := Nat.odd_iff.mp (odd_divisor_of_odd hdvd hm)
    by_cases h : d = 1
    · exact .inl (by exact_mod_cast h)
    · have hpos : 0 < d := Nat.pos_of_dvd_of_pos hdvd hm0
      have hgt : (1 : ℕ) < d := by omega
      exact .inr (by omega)
  by_cases hex : ∃ d ∈ s, (3 : ℤ) ≤ (d : ℤ)
  · obtain ⟨ d, hd, hge ⟩ := hex
    have hle : (d : ℤ) ≤ ∑ x ∈ s, (x : ℤ) :=
      Finset.single_le_sum (fun x _ => Nat.cast_nonneg x) hd
    rw [hsum] at hle
    omega
  · have hall : ∀ d ∈ s, ¬((3 : ℤ) ≤ (d : ℤ)) := by intro d hd hge; exact hex ⟨d, hd, hge⟩
    have hsub : s ⊆ ({1} : Finset ℕ) := by
      intro d hd
      rcases hcase d hd with h | h
      · exact Finset.mem_singleton.mpr (by exact_mod_cast h)
      · exact absurd h (hall d hd)
    rcases Finset.subset_singleton_iff.mp hsub with rfl | hs0
    · simp at hsum
    · rw [hs0, Finset.sum_singleton] at hsum
      omega

---- **⟨P - 2⟩ is not a sum of distinct proper divisors of ⟨315 p⟩** (odd ⟨p⟩). The complement inside the
-- divisor set would have to sum to ⟨P - (P - 2) = 2⟩, and the lemma above forbids that.
theorem sub2_not_subsum (p : ℕ) (hodd : Odd (315 * p)) :
    ¬ ∃ s ⊆ (315 * p).properDivisors,
      ∑ d ∈ s, (d : ℤ) = PZ (315 * p) - 2 := by
  rintro ⟨ s, hs, hsum ⟩
  set T := (315 * p).properDivisors \ s
  have hfull : ∑ d ∈ (315 * p).properDivisors, (d : ℤ) = PZ (315 * p) := rfl
  have hdis : Disjoint T s := Finset.sdiff_disjoint
  have hun : T ∪ s = (315 * p).properDivisors := Finset.sdiff_union_of_subset hs
  have hU : (∑ d ∈ T, (d : ℤ)) + ∑ d ∈ s, (d : ℤ) =
      ∑ d ∈ (315 * p).properDivisors, (d : ℤ) := by rw [← Finset.sum_union hdis, hun]
  rw [hfull, hsum] at hU
  have h2 : ∑ d ∈ T, (d : ℤ) = 2 := by omega
  exact two_not_subsum hodd ⟨ T, Finset.sdiff_subset, h2 ⟩

-- **⟨P - 1⟩ IS such a sum:** drop the divisor ⟨1⟩. So the ceiling is not lower than ⟨P - 3⟩. --
theorem sub1_is_subsum (p : ℕ) (hp : p.Prime) :
    ∃ s ⊆ (315 * p).properDivisors, ∑ d ∈ s, (d : ℤ) = PZ (315 * p) - 1 := by
  have hfull : ∑ d ∈ (315 * p).properDivisors, (d : ℤ) = PZ (315 * p) := rfl
  have h1 : (1 : ℕ) ∈ (315 * p).properDivisors :=
    Nat.mem_properDivisors.mpr ⟨ Nat.one_dvd _,
      Nat.lt_trans (by norm_num : (1 : ℕ) < 315) (lt_mul_315 p hp) ⟩
  set T := (315 * p).properDivisors \ ({1} : Finset ℕ)
  have hS : ∑ d ∈ ({1} : Finset ℕ), (d : ℤ) = 1 := by simp
  have hs1 : ({1} : Finset ℕ) ⊆ (315 * p).properDivisors := Finset.singleton_subset_iff.mpr h1
  have hdis : Disjoint T ({1} : Finset ℕ) := Finset.sdiff_disjoint
  have hun : T ∪ ({1} : Finset ℕ) = (315 * p).properDivisors := Finset.sdiff_union_of_subset hs1
  have hU : (∑ d ∈ T, (d : ℤ)) + ∑ d ∈ ({1} : Finset ℕ), (d : ℤ) =
      ∑ d ∈ (315 * p).properDivisors, (d : ℤ) := by rw [← Finset.sum_union hdis, hun]
  rw [hfull, hS] at hU
  have hkey : ∑ d ∈ T, (d : ℤ) = PZ (315 * p) - 1 := by
    omega
  exact ⟨ T, Finset.sdiff_subset, hkey ⟩

-- **⟨P - 3⟩ IS such a sum:** drop the divisor ⟨3⟩. cover69's ladder top is attained by a single divisor, so the
-- ceiling ⟨P - 3⟩ is exact, not merely an upper bound.
theorem sub3_is_subsum (p : ℕ) (hp : p.Prime) :
    ∃ s ⊆ (315 * p).properDivisors, ∑ d ∈ s, (d : ℤ) = PZ (315 * p) - 3 := by
  have hfull : ∑ d ∈ (315 * p).properDivisors, (d : ℤ) = PZ (315 * p) := rfl
  have h3 : (3 : ℕ) ∈ (315 * p).properDivisors :=
    Nat.mem_properDivisors.mpr ⟨ dvd_mul_of_dvd_left (by norm_num : (3 : ℕ) ∣ 315) p,
      Nat.lt_trans (by norm_num : (3 : ℕ) < 315) (lt_mul_315 p hp) ⟩
  set T := (315 * p).properDivisors \ ({3} : Finset ℕ)
  have hS : ∑ d ∈ ({3} : Finset ℕ), (d : ℤ) = 3 := by simp
  have hs3 : ({3} : Finset ℕ) ⊆ (315 * p).properDivisors := Finset.singleton_subset_iff.mpr h3
  have hdis : Disjoint T ({3} : Finset ℕ) := Finset.sdiff_disjoint
  have hun : T ∪ ({3} : Finset ℕ) = (315 * p).properDivisors := Finset.sdiff_union_of_subset hs3
  have hU : (∑ d ∈ T, (d : ℤ)) + ∑ d ∈ ({3} : Finset ℕ), (d : ℤ) =
      ∑ d ∈ (315 * p).properDivisors, (d : ℤ) := by rw [← Finset.sum_union hdis, hun]
  rw [hfull, hS] at hU
  have hkey : ∑ d ∈ T, (d : ℤ) = PZ (315 * p) - 3 := by
    omega
  exact ⟨ T, Finset.sdiff_subset, hkey ⟩

-- Oddness of ⟨315 p⟩ for odd ⟨p⟩: the leaf's ⟨Odd n⟩ premise, supplied for the family. --
theorem odd_315p (p : ℕ) (hp : p.Prime) (h2 : p ≠ 2) : Odd (315 * p) :=
  Nat.odd_mul.mpr ⟨ by decide, Nat.odd_iff.mpr ((Nat.Prime.eq_two_or_odd hp).resolve_left h2) ⟩

---- **THE CEILING, ORDER-FREE.** The proper divisors of ⟨315 p⟩ do NOT cover ⟨[3, P - 2]⟩: the value ⟨P - 2⟩
-- has no witness at all, so no order of rungs and no choice of subsets buys one. family70's sorted stall at 310 is not the
-- wall; this is.
theorem no_cover_at_P_minus_2 (p : ℕ) (hp : p.Prime) (hpd : ¬ (p ∣ 315)) (hodd : Odd (315 * p)) :
    ¬ CoveredOn (315 * p).properDivisors (PZ (315 * p) - 2) := by
  intro h
  have hP : PZ (315 * p) = 624 + 309 * (p : ℤ) := PZ_315p p hp hpd
  have h2 := Nat.Prime.two_le hp
  obtain ⟨ s, hs, hsum ⟩ := h (PZ (315 * p) - 2) (by rw [hP]; omega) (le_refl _)
  exact sub2_not_subsum p hodd ⟨ s, hs, hsum ⟩

-- **The ceiling in one line.** Any interval ⟨[3, N]⟩ the proper divisors of ⟨315 p⟩ cover stops at ⟨P - 3⟩:
-- ladder66 and cover69 are optimal, at every member of the family, in every rung order.
theorem ceiling (p : ℕ) (hp : p.Prime) (hpd : ¬ (p ∣ 315)) (hodd : Odd (315 * p)) {N : ℤ}
    (hcov : CoveredOn (315 * p).properDivisors N) : N ≤ PZ (315 * p) - 3 := by
  by_contra hnot
  refine no_cover_at_P_minus_2 p hp hpd hodd (fun y h3 hy => hcov y h3 (le_trans hy ?_))
  omega

---- **The leaf's coverage premise forces ⟨3 ≤ L⟩ on the whole ⟨315⟩ family.** The leaf asks (brief line 46) that
-- every ⟨y⟩ in ⟨[L, P - L]⟩ be a sum of distinct proper divisors of ⟨b⟩, for each window ⟨(L, g)⟩ with
-- ⟨1 ≤ L⟩ (line 44). At ⟨L = 1⟩ and ⟨L = 2⟩ that premise is FALSE for every ⟨b = 315 p⟩: ⟨P - 2⟩ sits
-- inside the window and is not a subsum. So the smallest window the leaf can ask this branch to pay for is ⟨L = 3⟩, the
-- window ladder66 and cover69 were built for.
theorem leaf_forces_L_ge_3 (p : ℕ) (hp : p.Prime) (hpd : ¬ (p ∣ 315)) (hodd : Odd (315 * p))
    (L : ℤ) (hL1 : (1 : ℤ) ≤ L) (hL2 : L ≤ 2) :
    ¬ (∀ y : ℤ, L ≤ y -> y ≤ PZ (315 * p) - L ->
      ∃ s ⊆ (315 * p).properDivisors, ∑ d ∈ s, (d : ℤ) = y) := by
  intro hpre
  have hP : PZ (315 * p) = 624 + 309 * (p : ℤ) := PZ_315p p hp hpd
  have h2 := Nat.Prime.two_le hp
  obtain ⟨ s, hs, hsum ⟩ := hpre (PZ (315 * p) - 2) (by omega) (by omega)
  exact sub2_not_subsum p hodd ⟨ s, hs, hsum ⟩

-- The branch's smallest member, by name. --
theorem prime107 : Nat.Prime (107 : ℕ) := by decide
theorem odd33705 : Odd (33705 : ℕ) := odd_315p 107 prime107 (by omega)

-- **The certificate.** cover69 covers ⟨[3, 33684]⟩ at ⟨b = 33705⟩; ⟨33685 = P - 2⟩ is NOT covered. The ladder
-- was finished, not stalled.
theorem no_cover_33705 : ¬ CoveredOn (33705 : ℕ).properDivisors (PZ 33705 - 2) :=
  no_cover_at_P_minus_2 107 prime107 (by decide) odd33705

theorem PZ_33705 : PZ 33705 = (33687 : ℤ) := by
  rw [show (33705 : ℕ) = 315 * 107 by rfl, PZ_315p 107 prime107 (by decide)]
  norm_num

theorem ceiling_33705 : ¬ CoveredOn (33705 : ℕ).properDivisors (33685 : ℤ) := by
  intro h
  have h2 : PZ 33705 - 2 = (33685 : ℤ) := by rw [PZ_33705]; norm_num
  rw [← h2] at h
  exact no_cover_33705 h

end LaneCeil73

#print axioms LaneCeil73.two_not_subsum
#print axioms LaneCeil73.sub2_not_subsum
#print axioms LaneCeil73.no_cover_at_P_minus_2
#print axioms LaneCeil73.ceiling
#print axioms LaneCeil73.leaf_forces_L_ge_3
#print axioms LaneCeil73.ceiling_33705
