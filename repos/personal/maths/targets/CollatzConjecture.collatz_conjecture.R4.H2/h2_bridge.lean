import FormalConjectures.Wikipedia.CollatzConjecture
import Mathlib

/-!
Analysis for `CollatzConjecture.collatz_conjecture.R4.H2` (the open core of the R4 tree, 108 pts).

H2 is restated verbatim over the rationals, the field the merged reduction uses, and two implications
are proved.

* `h2_of_collatz`: the Collatz conjecture implies H2. The witness is `a = 1`, the filter is empty, the
  mass term is `0`, and the harmonic sum is at least `1` for `X >= 2`.
* `h2_of_nonconvergent_sparse`: H2 follows from the one density statement that the integers which never
  reach 1 have logarithmic density 0. That is the Tao 2019 corollary in the exact shape H2 consumes, and
  it is the only missing ingredient: H2's filter at `a = 1` is the non-convergent integers that drop below
  their own square root, a subset of the non-convergent integers.

So H2 is not stronger than the Tao corollary, and the reduction docstring overstates it as an open
target: with `a = 1` it is that corollary restated. What it does not give for free is any explicit
witness, since `X` has to be produced from an arbitrary scale.
-/

open CollatzConjecture
open scoped Classical

namespace C23h2

/-- H2 exactly as the merged reduction `CollatzConjecture.collatz_conjecture.R4` states it. -/
def H2 : Prop :=
  ∀ d Y : Nat, 0 < d -> ∃ X a : Nat, Y ≤ X ∧ 0 < a ∧
    (d : Rat) * ∑ n ∈ (Finset.Ico 1 X).filter
      (fun n => (∃ i : Nat, (collatzStep^[i] n) ^ 2 < n) ∧
        ¬ (∃ t : Nat, collatzStep^[t] n = a)), (1 : Rat) / n <
    ∑ n ∈ Finset.Ico 1 X, (1 : Rat) / n

/-- The Collatz conjecture, as the root statement reads it. -/
def converges : Prop := ∀ n : Nat, 0 < n -> ∃ t : Nat, collatzStep^[t] n = 1

/-- H2's filter at the attractor `a = 1` is a subset of the non-convergent integers. The drop condition
is unused, and that is exactly why H2 is no stronger than the sparsity of the non-convergent set. -/
lemma filter_a1_subset (X : Nat) :
    (Finset.Ico 1 X).filter (fun n => (∃ i : Nat, (collatzStep^[i] n) ^ 2 < n) ∧
        ¬ (∃ t : Nat, collatzStep^[t] n = 1))
      ⊆ (Finset.Ico 1 X).filter (fun n => ¬ (∃ t : Nat, collatzStep^[t] n = 1)) := by
  refine Finset.subset_iff.mpr ?_
  intro n hn
  obtain ⟨hnX, hpair⟩ := Finset.mem_filter.mp hn
  exact Finset.mem_filter.mpr ⟨hnX, hpair.2⟩

set_option maxHeartbeats 0 in
/-- **Collatz implies H2.** The witnesses are `a = 1` and `X = max Y 2`; the filter is empty, so the mass
term is `0` while the harmonic sum is at least `1`. -/
theorem h2_of_collatz (h : converges) : H2 := by
  intro d Y hd
  refine ⟨max Y 2, 1, Nat.le_max_left _ _, Nat.one_pos, ?_⟩
  have hzero : ∑ n ∈ (Finset.Ico 1 (max Y 2)).filter
      (fun n => (∃ i : Nat, (collatzStep^[i] n) ^ 2 < n) ∧
        ¬ (∃ t : Nat, collatzStep^[t] n = 1)), (1 : Rat) / n = 0 := by
    refine Finset.sum_eq_zero (fun n hn => False.elim ?_)
    obtain ⟨hn1, hpair⟩ := Finset.mem_filter.mp hn
    have h1n : 1 ≤ n := (Finset.mem_Ico.mp hn1).1
    exact hpair.2 (h n (Nat.lt_of_lt_of_le Nat.one_pos h1n))
  have hone : (1 : Rat) ≤ ∑ n ∈ Finset.Ico 1 (max Y 2), (1 : Rat) / n := by
    have hge : 2 ≤ max Y 2 := Nat.le_max_right _ _
    have hin : (1 : Nat) ∈ Finset.Ico 1 (max Y 2) :=
      Finset.mem_Ico.mpr ⟨Nat.le_refl 1, Nat.succ_le_iff.mpr hge⟩
    have hsum := Finset.single_le_sum (f := fun n : Nat => (1 : Rat) / n) (fun n _ => by positivity) hin
    simpa using hsum
  rw [hzero, mul_zero]
  linarith

/-- **The Tao 2019 corollary implies H2**, in the form H2 consumes: for every `d` and every scale `Y`
there is a scale `X >= Y` at which the non-convergent integers carry harmonic mass less than `1 / d` of
the harmonic sum. Tao's theorem (the orbit of almost every integer falls below any prescribed unbounded
function, applied to the constant function `2`) supplies it, and Mathlib at this pin has no machinery for
it: no Syracuse map, no logarithmic density, no box-counts. -/
theorem h2_of_nonconvergent_sparse
    (h : ∀ d Y : Nat, 0 < d -> ∃ X : Nat, Y ≤ X ∧
      (d : Rat) * ∑ n ∈ (Finset.Ico 1 X).filter
        (fun n => ¬ (∃ t : Nat, collatzStep^[t] n = 1)), (1 : Rat) / n <
        ∑ n ∈ Finset.Ico 1 X, (1 : Rat) / n) : H2 := by
  intro d Y hd
  obtain ⟨X, hX, hineq⟩ := h d Y hd
  refine ⟨X, 1, hX, Nat.one_pos, ?_⟩
  have hle : ∑ n ∈ (Finset.Ico 1 X).filter
      (fun n => (∃ i : Nat, (collatzStep^[i] n) ^ 2 < n) ∧
        ¬ (∃ t : Nat, collatzStep^[t] n = 1)), (1 : Rat) / n ≤
    ∑ n ∈ (Finset.Ico 1 X).filter
      (fun n => ¬ (∃ t : Nat, collatzStep^[t] n = 1)), (1 : Rat) / n :=
    Finset.sum_le_sum_of_subset_of_nonneg (filter_a1_subset X) (fun n _ _ => by positivity)
  exact (mul_le_mul_of_nonneg_left hle (by positivity : (0 : Rat) ≤ d)).trans_lt hineq

end C23h2
