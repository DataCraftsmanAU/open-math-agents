import FormalConjectures.Wikipedia.CollatzConjecture
import Mathlib

/-!
Analysis for `CollatzConjecture.collatz_conjecture.R4.H3`: the hypothesis over the field the target
uses, the mass monotonicity that the natural-density bridge has backwards, and the transfer lemma.
-/

open CollatzConjecture
open scoped Classical

namespace C23

/-- H3 exactly as the merged reduction states it, over ℚ. -/
def H3 : Prop :=
  ∀ b : ℕ, b % 432 = 5 → ∃ d N : ℕ, 0 < d ∧ ∀ X : ℕ, N ≤ X →
    ∑ n ∈ Finset.Ico 1 X, (1 : ℚ) / n ≤
    (d : ℚ) * ∑ n ∈ (Finset.Ico 1 X).filter (fun n => ∃ t : ℕ, collatzStep^[t] n = b), (1 : ℚ) / n

/-- The mass of any filtered family is at most the full harmonic sum. -/
lemma mass_le_harmonic (X : ℕ) (p : ℕ → Prop) :
    ∑ n ∈ (Finset.Ico 1 X).filter p, (1 : ℚ) / n ≤
      ∑ n ∈ Finset.Ico 1 X, (1 : ℚ) / n := by
  refine Finset.sum_le_sum_of_subset_of_nonneg ?_ (fun n _ _ => by positivity)
  exact Finset.filter_subset _ _

/-- Reaching a target is transitive along an orbit. -/
lemma reaches_trans {b c n : ℕ} (hn : ∃ i : ℕ, collatzStep^[i] n = c)
    (hc : ∃ j : ℕ, collatzStep^[j] c = b) : ∃ t : ℕ, collatzStep^[t] n = b := by
  obtain ⟨i, hi⟩ := hn
  obtain ⟨j, hj⟩ := hc
  exact ⟨i + j, by rw [Nat.add_comm i j, Function.iterate_add_apply, hi, hj]⟩

/-- The predecessor set of a source sits inside the predecessor set of anything the source reaches. -/
lemma mass_mono {bFrom b X : ℕ} (hb : ∃ s : ℕ, collatzStep^[s] bFrom = b) :
    (Finset.Ico 1 X).filter (fun n => ∃ t : ℕ, collatzStep^[t] n = bFrom)
      ⊆ (Finset.Ico 1 X).filter (fun n => ∃ t : ℕ, collatzStep^[t] n = b) := by
  intro n hn
  obtain ⟨hnX, hreach⟩ := Finset.mem_filter.mp hn
  exact Finset.mem_filter.mpr ⟨hnX, reaches_trans hreach hb⟩

/-- Transfer: a mass bound at a source carries to every target the source reaches, with the same
constants. Mass is monotone upward along an orbit, which is the only direction that pays. -/
lemma H3_of_source {bFrom b : ℕ} (hb : ∃ s : ℕ, collatzStep^[s] bFrom = b)
    (hFrom : ∃ d N : ℕ, 0 < d ∧ ∀ X : ℕ, N ≤ X →
      ∑ n ∈ Finset.Ico 1 X, (1 : ℚ) / n ≤
        (d : ℚ) * ∑ n ∈ (Finset.Ico 1 X).filter
          (fun n => ∃ t : ℕ, collatzStep^[t] n = bFrom), (1 : ℚ) / n) :
    ∃ d N : ℕ, 0 < d ∧ ∀ X : ℕ, N ≤ X →
      ∑ n ∈ Finset.Ico 1 X, (1 : ℚ) / n ≤
        (d : ℚ) * ∑ n ∈ (Finset.Ico 1 X).filter
          (fun n => ∃ t : ℕ, collatzStep^[t] n = b), (1 : ℚ) / n := by
  obtain ⟨d, N, hd, hden⟩ := hFrom
  refine ⟨d, N, hd, fun X hX => ?_⟩
  refine le_trans (hden X hX) (mul_le_mul_of_nonneg_left ?_ (by positivity))
  exact Finset.sum_le_sum_of_subset_of_nonneg (mass_mono hb) (fun n _ _ => by positivity)

end C23
