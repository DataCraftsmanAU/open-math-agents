import FormalConjectures.Wikipedia.CollatzConjecture
import Mathlib

/-!
The exact locus of a Collatz counterexample. The H1 set of the merged reduction
CollatzConjecture.collatz_conjecture.R4 is inhabited exactly when some positive integer never reaches
1. Banked for the H1 and H2 steps of that tree.
-/

open CollatzConjecture
open Classical

namespace C23locus

/-- Positive integers that never reach 1. -/
def NC (n : ℕ) : Prop := 0 < n ∧ ∀ t : ℕ, collatzStep^[t] n ≠ 1

/-- The H1 locus of reduction R4: at least 2, and the orbit never drops below the square root. -/
def H1set (n : ℕ) : Prop := 2 ≤ n ∧ ∀ i : ℕ, n ≤ (collatzStep^[i] n) ^ 2

/-- The Collatz step keeps a positive number positive. -/
lemma step_pos {n : ℕ} (h : 0 < n) : 0 < collatzStep n := by
  show (if Even n then n / 2 else 3 * n + 1) > 0
  split
  · rcases (by assumption : Even n) with ⟨k, rfl⟩
    omega
  · omega

/-- Iterating keeps a positive orbit positive. -/
lemma iterate_pos {n : ℕ} (h : 0 < n) (i : ℕ) : 0 < collatzStep^[i] n := by
  induction i with
  | zero => exact h
  | succ i ih =>
    rw [Function.iterate_succ_apply']
    exact step_pos ih

/-- Non-convergence is inherited forward along an orbit. -/
lemma NC_forward {n : ℕ} (hn : NC n) {i : ℕ} : NC (collatzStep^[i] n) := by
  obtain ⟨hn0, hnc⟩ := hn
  refine ⟨iterate_pos hn0 i, ?_⟩
  intro t ht
  exact hnc (t + i) (by rw [Function.iterate_add_apply, ht])

/-- A non-convergent number whose orbit drops below its own square root has a smaller non-convergent
number in its orbit. Under the least-element hypothesis that is a contradiction, and this is the
descent step the H2 filter cannot escape. -/
lemma NC_drop_irreducible {n : ℕ} (ih : ∀ m, m < n → NC m → False) (hn : NC n)
    (hdrop : ∃ i : ℕ, (collatzStep^[i] n) ^ 2 < n) : False := by
  obtain ⟨i, hx⟩ := hdrop
  have hxlt : collatzStep^[i] n < n := by
    have hpos : 0 < collatzStep^[i] n := iterate_pos hn.1 i
    have : collatzStep^[i] n ≤ (collatzStep^[i] n) ^ 2 :=
      Nat.le_self_pow (by omega : (2 : ℕ) ≠ 0) _
    omega
  exact ih _ hxlt (NC_forward hn)

/-- The least non-convergent positive integer exists when there is one. -/
lemma exists_least_NC (h : ∃ n, NC n) : ∃ n0, NC n0 ∧ ∀ m, NC m → n0 ≤ m := by
  refine ⟨Nat.find h, Nat.find_spec h, ?_⟩
  intro m hm
  by_contra hc
  exact Nat.find_min h (by omega) hm

/-- **The locus theorem.** The H1 locus of reduction R4 is inhabited if and only if the Collatz
conjecture fails: the least counterexample has a non-decreasing orbit, and a member of the locus that
reached 1 would satisfy n ≤ 1. -/
theorem h1set_nonempty_iff_collatz_fails : (∃ n, H1set n) <-> (∃ n, NC n) := by
  constructor
  · rintro ⟨n, hn⟩
    simp only [H1set] at hn
    obtain ⟨hn2, h⟩ := hn
    exact Exists.intro n (And.intro (by omega) (fun t ht => by
      have hsq := h t
      rw [ht] at hsq
      omega))
  · intro h
    obtain ⟨n0, hn0, hmin⟩ := exists_least_NC h
    obtain ⟨hn0pos, hnc⟩ := hn0
    have hn : NC n0 ∧ ∀ m, NC m → n0 ≤ m := And.intro (And.intro hn0pos hnc) hmin
    have h2 : 2 ≤ n0 := by
      by_contra hc
      have h1 : n0 = 1 := by omega
      rw [h1] at hnc
      exact hnc 0 rfl
    have hmain : H1set n0 := by
      simp only [H1set]
      refine And.intro h2 ?_
      intro i
      have hge : n0 ≤ collatzStep^[i] n0 := by
        by_contra hc
        exact hc (hmin _ (NC_forward hn.1))
      have hsq : collatzStep^[i] n0 ≤ (collatzStep^[i] n0) ^ 2 :=
        Nat.le_self_pow (by omega : (2 : ℕ) ≠ 0) _
      omega
    exact Exists.intro n0 hmain

end C23locus
