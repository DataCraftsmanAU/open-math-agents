import FormalConjectures.Wikipedia.CollatzConjecture
import Mathlib

/-!
Pre-work for `CollatzConjecture.collatz_conjecture.R4.H3`: the bridge from a natural-density lower
bound on the predecessor set to the logarithmic-density hypothesis H3.
-/

open CollatzConjecture
open scoped Classical

namespace Probe

def H3 : Prop :=
  ∀ b : ℕ, b % 432 = 5 → ∃ d N : ℕ, 0 < d ∧ ∀ X : ℕ, N ≤ X →
    ∑ n ∈ Finset.Ico 1 X, (1 : ℝ) / n ≤
    (d : ℝ) * ∑ n ∈ (Finset.Ico 1 X).filter (fun n => ∃ t : ℕ, collatzStep^[t] n = b), (1 : ℝ) / n

/-- The harmonic sum over an initial interval is at most its length: every weight is ≤ 1. -/
lemma harmonic_le_card (X : ℕ) : ∑ n ∈ Finset.Ico 1 X, (1 : ℝ) / n ≤ (X : ℝ) := by
  have hterm : ∀ n ∈ Finset.Ico 1 X, (1 : ℝ) / n ≤ 1 := by
    intro n hn
    have h1 : 1 ≤ n := (Finset.mem_Ico.mp hn).1
    rw [div_le_one (by positivity : (0 : ℝ) < n)]
    exact_mod_cast h1
  calc ∑ n ∈ Finset.Ico 1 X, (1 : ℝ) / n ≤ ∑ n ∈ Finset.Ico 1 X, (1 : ℝ) :=
      Finset.sum_le_sum hterm
    _ = ((X - 1 : ℕ) : ℝ) := by
      rw [Finset.sum_const, Nat.card_Ico, nsmul_eq_mul]
      simp
    _ ≤ (X : ℝ) := by exact_mod_cast Nat.sub_le X 1

/-- Halving undoes doubling in one Collatz step. -/
lemma step_double (m : ℕ) : collatzStep (2 * m) = m := by
  simp [collatzStep]

/-- The predecessor set of a target is closed under doubling. -/
lemma reaches_double {b m : ℕ} {t : ℕ} (h : collatzStep^[t] m = b) :
    collatzStep^[t + 1] (2 * m) = b := by
  rw [Function.iterate_add_apply, Function.iterate_one, step_double]
  exact h

/-- So it is closed under every power of two, which is how a density bound is transported. -/
lemma reaches_pow_two {b m : ℕ} (k : ℕ) {t : ℕ} (h : collatzStep^[t] m = b) :
    ∃ s : ℕ, collatzStep^[s] (2 ^ k * m) = b := by
  induction k with
  | zero =>
    refine ⟨t, ?_⟩
    simpa using h
  | succ k ih =>
    obtain ⟨s, hs⟩ := ih
    refine ⟨s + 1, ?_⟩
    have h2 : 2 ^ (k + 1) * m = 2 * (2 ^ k * m) := by
      rw [pow_succ]
      ring
    rw [h2]
    exact reaches_double hs

/-- A natural-density lower bound for the predecessor set discharges the logarithmic-density
hypothesis: the full harmonic sum is only linear in the cutoff. -/
lemma H3_of_natural_density
    (hyp : ∀ b : ℕ, b % 432 = 5 → ∃ d N : ℕ, 0 < d ∧ ∀ X : ℕ, N ≤ X →
      (X : ℝ) ≤ (d : ℝ) * ∑ n ∈ (Finset.Ico 1 X).filter
        (fun n => ∃ t : ℕ, collatzStep^[t] n = b), (1 : ℝ) / n) :
    H3 := by
  intro b hb
  obtain ⟨d, N, hd, hlower⟩ := hyp b hb
  exact ⟨d, N, hd, fun X hX => le_trans (harmonic_le_card X) (hlower X hX)⟩

/-- Reaching a target is transitive along an orbit: a predecessor of a predecessor is a predecessor. -/
lemma reaches_trans {b c : ℕ} {n : ℕ} (hn : ∃ i : ℕ, collatzStep^[i] n = c)
    (hc : ∃ j : ℕ, collatzStep^[j] c = b) : ∃ t : ℕ, collatzStep^[t] n = b := by
  obtain ⟨i, hi⟩ := hn
  obtain ⟨j, hj⟩ := hc
  exact ⟨i + j, by rw [Nat.add_comm i j, Function.iterate_add_apply, hi, hj]⟩

/-- The hypothesis transfers up an orbit. If every orbit that reaches bFrom also reaches bTo, then a
density bound at bTo is one at bFrom. This is the shape the reduction uses for its witness b = 5. -/
lemma H3_of_predecessor_subset {bFrom bTo : ℕ}
    (hsub : ∀ n : ℕ, (∃ t : ℕ, collatzStep^[t] n = bFrom) → ∃ t : ℕ,
      collatzStep^[t] n = bTo)
    (hb : ∀ b : ℕ, b % 432 = 5 → ∃ d N : ℕ, 0 < d ∧ ∀ X : ℕ, N ≤ X →
      ∑ n ∈ Finset.Ico 1 X, (1 : ℝ) / n ≤
      (d : ℝ) * ∑ n ∈ (Finset.Ico 1 X).filter
        (fun n => ∃ t : ℕ, collatzStep^[t] n = b), (1 : ℝ) / n)
    (hbFrom : bFrom % 432 = 5) :
    ∃ d N : ℕ, 0 < d ∧ ∀ X : ℕ, N ≤ X →
      ∑ n ∈ Finset.Ico 1 X, (1 : ℝ) / n ≤
      (d : ℝ) * ∑ n ∈ (Finset.Ico 1 X).filter
        (fun n => ∃ t : ℕ, collatzStep^[t] n = bTo), (1 : ℝ) / n := by
  obtain ⟨d, N, hd, hden⟩ := hb bFrom hbFrom
  refine ⟨d, N, hd, fun X hX => ?_⟩
  refine le_trans (hden X hX) (mul_le_mul_of_nonneg_left ?_ (by positivity))
  have hsets : (Finset.Ico 1 X).filter (fun n => ∃ t : ℕ, collatzStep^[t] n = bFrom)
      ⊆ (Finset.Ico 1 X).filter (fun n => ∃ t : ℕ, collatzStep^[t] n = bTo) := by
    intro n hn
    obtain ⟨hnX, hreach⟩ := Finset.mem_filter.mp hn
    exact Finset.mem_filter.mpr ⟨hnX, hsub n hreach⟩
  exact Finset.sum_le_sum_of_subset_of_nonneg hsets (fun n _ _ => by positivity)
end Probe
