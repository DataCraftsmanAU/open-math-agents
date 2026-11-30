import OMAReductions.R_oeis_a273003_R1
import Mathlib

/-
A273003, hypothesis H1. `Nat.fib 16 = 987`, and `Nat.digits 10 987` lists the digits from the
least significant one, so its reverse is `[9, 8, 7]`. Each entry of that list is at least every
entry after it, which is exactly `IsDescendingDigits`, proved by three `List.Pairwise.cons`.
-/
theorem OMA.solution : OMA.R_oeis_a273003_R1.H1 := by
  have hfib : Nat.fib 16 = 987 := by decide
  have hd : (Nat.digits 10 987).reverse = [9, 8, 7] := by decide
  show ∃ n : ℕ, Nat.fib n = 987 ∧ OMA.S_oeis_a273003.IsDescendingDigits 987
  refine ⟨16, hfib, ?_⟩
  show List.Pairwise (fun a b : ℕ => b ≤ a) (Nat.digits 10 987).reverse
  rw [hd]
  refine List.Pairwise.cons ?_
    (List.Pairwise.cons ?_
      (List.Pairwise.cons ?_ List.Pairwise.nil))
  · intro a' ha'
    simp at ha'
    omega
  · intro a' ha'
    simp at ha'
    omega
  · intro a' ha'
    cases ha'
