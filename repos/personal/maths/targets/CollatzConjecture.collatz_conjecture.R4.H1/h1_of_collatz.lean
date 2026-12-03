import FormalConjectures.Wikipedia.CollatzConjecture
import Mathlib

/-!
Collatz implies H1 of the merged reduction CollatzConjecture.collatz_conjecture.R4: when the H1 locus
is empty the filtered mass is zero, and the strict inequality is the positivity of a harmonic sum.
-/

open CollatzConjecture
open scoped Classical

namespace C23h1

/-- The H1 locus of reduction R4, as the merged reduction states it. -/
def H1set (n : ℕ) : Prop := 2 ≤ n ∧ ∀ i : ℕ, n ≤ (collatzStep^[i] n) ^ 2

/-- H1 exactly as the merged reduction states it. -/
def H1 : Prop :=
  ∀ d : ℕ, 0 < d → ∃ N : ℕ, ∀ X : ℕ, N ≤ X →
    (d : ℚ) * ∑ n ∈ (Finset.Ico 2 X).filter
        (fun n => ∀ i : ℕ, n ≤ (collatzStep^[i] n) ^ 2), (1 : ℚ) / n <
      ∑ n ∈ Finset.Ico 1 X, (1 : ℚ) / n

/-- With an empty locus, the filtered harmonic mass is zero. -/
lemma sum_filter_eq_zero (X : ℕ) (h : ∀ n, ¬ (H1set n)) :
    ∑ n ∈ (Finset.Ico 2 X).filter (fun n => ∀ i : ℕ, n ≤ (collatzStep^[i] n) ^ 2),
        (1 : ℚ) / n = 0 := by
  refine Finset.sum_eq_zero (fun n hn => ?_)
  rw [Finset.mem_filter] at hn
  exact False.elim (h n ⟨(Finset.mem_Ico.mp hn.1).1, hn.2⟩)

/-- The harmonic sum over !`Ico 1 X`! is positive as soon as the interval is. -/
lemma harmonic_pos {X : ℕ} (hX : 2 ≤ X) : 0 < ∑ n ∈ Finset.Ico 1 X, (1 : ℚ) / n := by
  refine Finset.sum_pos (fun n hn => by
    have hpos : (0 : ℚ) < n := by exact_mod_cast (Finset.mem_Ico.mp hn).1
    positivity) ⟨1, ?_⟩
  rw [Finset.mem_Ico]
  omega

/-- **Collatz implies H1.** With no member in the locus the filtered mass is zero, and the reduction's
strict inequality is just `0 < H(X)`. Banked for the H1 step of the R4 tree. -/
theorem h1_of_locus_empty (h : ∀ n, ¬ (H1set n)) : H1 := by
  intro d hd
  refine ⟨2, fun X hX => ?_⟩
  rw [sum_filter_eq_zero X h, mul_zero]
  exact harmonic_pos hX

end C23h1
