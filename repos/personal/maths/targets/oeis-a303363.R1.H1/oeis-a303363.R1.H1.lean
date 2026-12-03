import OMAReductions.R_oeis_a303363_R1
import Mathlib

/-!
# Proof of `oeis-a303363.R1.H1`

`H1` is the finite range `n <= 41` of the conjecture on A303363: `0 < a n` for `1 < n`. The
definition of `a n` counts the tuples `(x, y, c, d)` in an explicit search box with `x <= y`,
`c <= d`, `2` dividing `c` and `x * (x + 1) / 2 + y * (y + 1) / 2 + 2 ^ c + 2 ^ d = n`, so one
representation inside the box is enough to put a tuple in the set and force `0 < a n`. The table
below supplies one representation for every `n` from 2 to 41. Every side condition is then a
statement about numerals, which the kernel discharges directly, so the file costs little to check.
-/

namespace OMA.Proof_oeis_a303363

open OMA.S_oeis_a303363

/-- A representation of `n` by the form, inside the search box, is a member of the counted `Finset`. -/
theorem pos_of_rep {n x y c d : ℕ} (hxx : x * x ≤ 2 * n) (hyy : y * y ≤ 2 * n)
    (hcc : 2 ^ c ≤ n) (hdd : 2 ^ d ≤ n) (hxy : x ≤ y) (hcd : c ≤ d) (heven : 2 ∣ c)
    (heq : x * (x + 1) / 2 + y * (y + 1) / 2 + 2 ^ c + 2 ^ d = n) : 0 < a n := by
  -- The box bounds are monotone images of the four size bounds, which keeps every side condition
  -- in plain numerals: `Nat.sqrt` and `Nat.log` never have to reduce inside a `Decidable` instance.
  have hx : x < (2 * n).sqrt + 1 := Nat.lt_succ_of_le (Nat.le_sqrt.mpr hxx)
  have hy : y < (2 * n).sqrt + 1 := Nat.lt_succ_of_le (Nat.le_sqrt.mpr hyy)
  have hc : c < Nat.log 2 n + 1 := Nat.lt_succ_of_le (Nat.le_log_of_pow_le (by norm_num) hcc)
  have hd : d < Nat.log 2 n + 1 := Nat.lt_succ_of_le (Nat.le_log_of_pow_le (by norm_num) hdd)
  unfold a
  have hmem : (⟨x, y, c, d⟩ : ℕ × ℕ × ℕ × ℕ) ∈
      Finset.range ((2 * n).sqrt + 1) ×ˢ Finset.range ((2 * n).sqrt + 1) ×ˢ
        Finset.range (Nat.log 2 n + 1) ×ˢ Finset.range (Nat.log 2 n + 1) := by
    simp only [Finset.mem_product, Finset.mem_range]
    exact ⟨hx, hy, hc, hd⟩
  refine Finset.card_pos.mpr ⟨⟨x, y, c, d⟩, Finset.mem_filter.mpr ⟨hmem, ?_⟩⟩
  exact ⟨hxy, hcd, heven, heq⟩
/-- The representations close the finite range. -/
theorem range_pos : ∀ n : ℕ, n ≤ 41 → 1 < n → 0 < a n := by
  intro n hn h1
  interval_cases n
  · refine pos_of_rep (x := 0) (y := 0) (c := 0) (d := 0) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ <;> decide
  · refine pos_of_rep (x := 0) (y := 1) (c := 0) (d := 0) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ <;> decide
  · refine pos_of_rep (x := 1) (y := 1) (c := 0) (d := 0) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ <;> decide
  · refine pos_of_rep (x := 0) (y := 2) (c := 0) (d := 0) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ <;> decide
  · refine pos_of_rep (x := 1) (y := 2) (c := 0) (d := 0) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ <;> decide
  · refine pos_of_rep (x := 1) (y := 2) (c := 0) (d := 1) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ <;> decide
  · refine pos_of_rep (x := 0) (y := 3) (c := 0) (d := 0) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ <;> decide
  · refine pos_of_rep (x := 1) (y := 3) (c := 0) (d := 0) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ <;> decide
  · refine pos_of_rep (x := 1) (y := 3) (c := 0) (d := 1) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ <;> decide
  · refine pos_of_rep (x := 2) (y := 3) (c := 0) (d := 0) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ <;> decide
  · refine pos_of_rep (x := 0) (y := 4) (c := 0) (d := 0) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ <;> decide
  · refine pos_of_rep (x := 1) (y := 4) (c := 0) (d := 0) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ <;> decide
  · refine pos_of_rep (x := 3) (y := 3) (c := 0) (d := 0) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ <;> decide
  · refine pos_of_rep (x := 2) (y := 4) (c := 0) (d := 0) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ <;> decide
  · refine pos_of_rep (x := 2) (y := 4) (c := 0) (d := 1) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ <;> decide
  · refine pos_of_rep (x := 0) (y := 5) (c := 0) (d := 0) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ <;> decide
  · refine pos_of_rep (x := 1) (y := 5) (c := 0) (d := 0) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ <;> decide
  · refine pos_of_rep (x := 1) (y := 5) (c := 0) (d := 1) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ <;> decide
  · refine pos_of_rep (x := 2) (y := 5) (c := 0) (d := 0) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ <;> decide
  · refine pos_of_rep (x := 2) (y := 5) (c := 0) (d := 1) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ <;> decide
  · refine pos_of_rep (x := 4) (y := 4) (c := 0) (d := 0) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ <;> decide
  · refine pos_of_rep (x := 0) (y := 6) (c := 0) (d := 0) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ <;> decide
  · refine pos_of_rep (x := 1) (y := 6) (c := 0) (d := 0) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ <;> decide
  · refine pos_of_rep (x := 1) (y := 6) (c := 0) (d := 1) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ <;> decide
  · refine pos_of_rep (x := 2) (y := 6) (c := 0) (d := 0) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ <;> decide
  · refine pos_of_rep (x := 4) (y := 5) (c := 0) (d := 0) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ <;> decide
  · refine pos_of_rep (x := 4) (y := 5) (c := 0) (d := 1) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ <;> decide
  · refine pos_of_rep (x := 3) (y := 6) (c := 0) (d := 0) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ <;> decide
  · refine pos_of_rep (x := 0) (y := 7) (c := 0) (d := 0) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ <;> decide
  · refine pos_of_rep (x := 1) (y := 7) (c := 0) (d := 0) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ <;> decide
  · refine pos_of_rep (x := 5) (y := 5) (c := 0) (d := 0) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ <;> decide
  · refine pos_of_rep (x := 2) (y := 7) (c := 0) (d := 0) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ <;> decide
  · refine pos_of_rep (x := 2) (y := 7) (c := 0) (d := 1) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ <;> decide
  · refine pos_of_rep (x := 5) (y := 5) (c := 0) (d := 2) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ <;> decide
  · refine pos_of_rep (x := 3) (y := 7) (c := 0) (d := 0) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ <;> decide
  · refine pos_of_rep (x := 3) (y := 7) (c := 0) (d := 1) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ <;> decide
  · refine pos_of_rep (x := 0) (y := 8) (c := 0) (d := 0) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ <;> decide
  · refine pos_of_rep (x := 1) (y := 8) (c := 0) (d := 0) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ <;> decide
  · refine pos_of_rep (x := 4) (y := 7) (c := 0) (d := 0) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ <;> decide
  · refine pos_of_rep (x := 2) (y := 8) (c := 0) (d := 0) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ <;> decide

end OMA.Proof_oeis_a303363

theorem OMA.solution : OMA.R_oeis_a303363_R1.H1 :=
  OMA.Proof_oeis_a303363.range_pos
