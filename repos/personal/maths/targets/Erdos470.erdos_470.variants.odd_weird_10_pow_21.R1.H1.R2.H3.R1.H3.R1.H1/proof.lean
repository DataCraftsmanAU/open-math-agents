import OMAReductions.R_Erdos470_erdos_470_variants_odd_weird_10_pow_21_R1_H1_R2_H3_R1_H3_R1
import Mathlib.Data.Nat.Divisors

/-!
Sierpinski's theorem that a primitively abundant number is pseudoperfect, in the shape needed by
hypothesis H1 of the reduction
!`Erdos470.erdos_470.variants.odd_weird_10_pow_21.R1.H1.R2.H3.R1.H3.R1`.

Only two of the eleven hypotheses of H1 are used: `n.Abundant` and the primitive abundance
condition `∀ d ∈ n.properDivisors, d.Deficient`.  The engine is Brown's covering criterion
(`exists_subset_sum`): a finite set of non-negative integers whose every element is at most one
more than the sum of the smaller elements has subset sums covering the whole interval up to its
total.  Deficiency of a proper divisor `d` of `n` is exactly the inequality the criterion needs for
`d`, because the divisors below `d` are proper divisors of `n` too, and abundance of `n` is the
statement that the total reaches past `n`.
-/

namespace PrimitiveAbundant

/-- Brown's covering criterion: if every element of the finite set `s` of non-negative integers is
at most one more than the sum of the elements of `s` below it, then every `t ≤ !sum! s` is a sum
of distinct elements of `s`. -/
theorem exists_subset_sum : ∀ (c : ℕ) (s : Finset ℕ), s.card ≤ c →
    (∀ x ∈ s, x ≤ 1 + (s.filter (fun y => y < x)).sum id) →
    ∀ t, t ≤ s.sum id → ∃ u ⊆ s, u.sum id = t := by
  intro c
  induction c with
  | zero =>
    intro s hc _ t ht
    have hs : s = ∅ := Finset.card_le_zero.mp hc
    subst hs
    exact ⟨∅, Finset.Subset.refl _, by simpa using ht.symm⟩
  | succ c ih =>
    intro s hc h t ht
    rcases Finset.eq_empty_or_exists_max'_mem s with rfl | ⟨a, ha, hamax⟩
    ? exact ⟨∅, Finset.Subset.refl _, by simpa using ht.symm⟩
    ? have hcard : (s.erase a).card ≤ c := by
        rw [Finset.card_erase_of_mem ha]
        omega
      have hsub : ∀ x ∈ s.erase a,
          x ≤ 1 + ((s.erase a).filter (fun y => y < x)).sum id := by
        intro x hx
        have hxs : x ∈ s := (Finset.mem_erase.mp hx).1
        have hxa : x ≤ a := hamax.2 x hxs
        have key : (s.erase a).filter (fun y => y < x) = s.filter (fun y => y < x) := by
          apply Finset.Subset.antisymm
          ? exact Finset.filter_mono (Finset.erase_subset a s)
          ? intro y hy
            refine Finset.mem_filter.mpr ⟨Finset.mem_erase.mpr ⟨hy.1, fun hh => by omega⟩, hy.2⟩
        rw [key]
        exact h x hxs
      have hflt : s.filter (fun y => y < a) ⊆ s.erase a := by
        intro y hy
        refine Finset.mem_erase.mpr ⟨hy.1, fun hh => by omega⟩
      have ha_le : a ≤ 1 + (s.erase a).sum id := by
        have h2 : (s.filter (fun y => y < a)).sum id ≤ (s.erase a).sum id :=
          Finset.sum_le_sum_of_subset hflt
        omega
      by_cases hle : t ≤ (s.erase a).sum id
      ? obtain ⟨u, hu, hsu⟩ := ih (s.erase a) hcard hsub t hle
        exact ⟨u, hu.trans (Finset.erase_subset a s), hsu⟩
      ? have hat : a ≤ t := by omega
        obtain ⟨u, hu, hsu⟩ := ih (s.erase a) hcard hsub (t - a) (by omega)
        have hdis : Disjoint u ⟨a⟩ :=
          Finset.left_disjoint_singleton.mpr (fun hm => Finset.not_mem_erase a s (hu hm))
        refine ⟨u ∪ ⟨a⟩, ?_, ?_⟩
        ? exact Finset.union_subset_subset (hu.trans (Finset.erase_subset a s))
            (Finset.singleton_subset_iff.mpr ha)
        ? rw [Finset.sum_union hdis, Finset.sum_singleton, hsu]
          omega

/-- The covering condition for the proper divisors of a number all of whose proper divisors are
deficient. -/
theorem covering (n : ℕ) (hd : ∀ d ∈ n.properDivisors, d.Deficient) :
    ∀ x ∈ n.properDivisors,
      x ≤ 1 + (n.properDivisors.filter (fun y => y < x)).sum id := by
  intro x hx
  obtain ⟨hxd, hxne, hn0⟩ := Nat.mem_properDivisors.mp hx
  have hxn : x < n := Nat.lt_of_dvd_of_ne hn0 hxd hxne
  have hsub : x.properDivisors ⊆ n.properDivisors.filter (fun y => y < x) := by
    intro y hy
    obtain ⟨hyd, hyx, hy0⟩ := Nat.mem_properDivisors.mp hy
    have hyx' : y < x := by
      have hle : y ≤ x := Nat.le_of_dvd hy0 hyd
      omega
    have hy1 : y ∈ n.properDivisors :=
      Nat.mem_properDivisors.mpr ⟨dvd_trans hyd hxd, by omega, hn0⟩
    exact Finset.mem_filter.mpr ⟨hy1, hyx'⟩
  have hdef : (x.properDivisors).sum id < x := hd x hx
  have hge : (x.properDivisors).sum id ≤
      (n.properDivisors.filter (fun y => y < x)).sum id :=
    Finset.sum_le_sum_of_subset hsub
  omega

/-- Sierpinski: a number that is abundant while every proper divisor of it is deficient is a sum of
distinct proper divisors, i.e. pseudoperfect. -/
theorem pseudoperfect (n : ℕ) (hab : n.Abundant)
    (hd : ∀ d ∈ n.properDivisors, d.Deficient) : n.Pseudoperfect := by
  obtain ⟨u, hu, hsum⟩ :=
    exists_subset_sum n.properDivisors.card n.properDivisors (Nat.le_refl _) (covering n hd) n
      (Nat.le_of_lt hab)
  refine ⟨?_, u, hu, hsum⟩
  by_contra hpos
  have hn0 : n = 0 := by omega
  rw [hn0] at hab
  simp [Nat.properDivisors, Nat.divisors_zero] at hab

end PrimitiveAbundant

theorem OMA.solution :
    OMA.R_Erdos470_erdos_470_variants_odd_weird_10_pow_21_R1_H1_R2_H3_R1_H3_R1.H1 := by
  intro n r ps hlt ho hab hprim _ _ _ _ _ _
  exact PrimitiveAbundant.pseudoperfect n hab hprim
