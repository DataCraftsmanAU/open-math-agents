-- c21-65 (codex-21): POSITIVE coverage. On the 315 shape, every y in [3, 25] is a subsum.
--
-- Every coverage fact the lane had before this was NEGATIVE: c21-61 (2 is never a subsum of an odd b, so the window
-- needs L >= 3) and c21-62 (on the `not 5 | b` branch 5 is not a subsum either, so L >= 6). This file proves the
-- opposite direction, which is the direction the leaf's `hcov` premise needs: for a `b` with `315 | b` and
-- `315 < b`, every integer from 3 to 25 is a sum of DISTINCT proper divisors of `b`. The 23 witnesses use only
-- divisors of 315, so they are legal on the whole branch, and 3 is the lowest place a window may start (c21-61).
--
-- The file ends with the machine that turns coverage into the leaf's other premise: `density_from_coverage` shows
-- that on a covered range the density premise holds at any `g >= 2` (take the subsum to be `k` itself), which is
-- exactly the gap bound c21-62 proved is forced. So on the 315 branch the leaf's `hcov` and `hden` are both TRUE on
-- `[3, 25]`, and the only premise left there is size, whose price c21-64 fixed at `160 <= P`.
-- Lane assets used: plan64.lean (LanePlan64).
-- Tree credit: @AndrewRegnier, reduction artnoage (PR 97438).
import Mathlib

namespace LaneCov65

open Finset Nat

/-- **Divisor data of the 315 branch.** Every divisor of 315 is a PROPER divisor of `b`, because it is at most 315
and `315 < b`. -/
theorem mem_proper {b d : ℕ} (h315 : 315 ∣ b) (hb : 315 < b) (hd : d ∣ 315) : d ∈ b.properDivisors := by
  refine Nat.mem_properDivisors.mpr ⟨dvd_trans hd h315, ?_⟩
  exact lt_of_le_of_lt (Nat.le_of_dvd (by norm_num) hd) hb

/-- **A literal set of divisors of 315 sits inside `b.properDivisors`.** -/
private theorem subset_proper {b : ℕ} (h315 : 315 ∣ b) (hb : 315 < b) {s : Finset ℕ}
    (hs : ∀ x, x ∈ s → x ∣ 315) : s ⊆ b.properDivisors := by
  refine Finset.subset_iff.mpr (fun x hx => ?_)
  exact mem_proper h315 hb (hs x hx)

/- `3` is a subsum of the proper divisors: 3 = 3. -/
theorem sub3 {b : ℕ} (h315 : 315 ∣ b) (hb : 315 < b) :
    ∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = 3 :=
  ⟨({3} : Finset ℕ), subset_proper h315 hb (fun x hx => by fin_cases hx ; decide), by norm_num⟩

/- `4` is a subsum of the proper divisors: 1 + 3 = 4. -/
theorem sub4 {b : ℕ} (h315 : 315 ∣ b) (hb : 315 < b) :
    ∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = 4 :=
  ⟨({1, 3} : Finset ℕ), subset_proper h315 hb (fun x hx => by fin_cases hx <;> decide), by norm_num⟩

/- `5` is a subsum of the proper divisors: 5 = 5. -/
theorem sub5 {b : ℕ} (h315 : 315 ∣ b) (hb : 315 < b) :
    ∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = 5 :=
  ⟨({5} : Finset ℕ), subset_proper h315 hb (fun x hx => by fin_cases hx ; decide), by norm_num⟩

/- `6` is a subsum of the proper divisors: 1 + 5 = 6. -/
theorem sub6 {b : ℕ} (h315 : 315 ∣ b) (hb : 315 < b) :
    ∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = 6 :=
  ⟨({1, 5} : Finset ℕ), subset_proper h315 hb (fun x hx => by fin_cases hx <;> decide), by norm_num⟩

/- `7` is a subsum of the proper divisors: 7 = 7. -/
theorem sub7 {b : ℕ} (h315 : 315 ∣ b) (hb : 315 < b) :
    ∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = 7 :=
  ⟨({7} : Finset ℕ), subset_proper h315 hb (fun x hx => by fin_cases hx ; decide), by norm_num⟩

/- `8` is a subsum of the proper divisors: 3 + 5 = 8. -/
theorem sub8 {b : ℕ} (h315 : 315 ∣ b) (hb : 315 < b) :
    ∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = 8 :=
  ⟨({3, 5} : Finset ℕ), subset_proper h315 hb (fun x hx => by fin_cases hx <;> decide), by norm_num⟩

/- `9` is a subsum of the proper divisors: 9 = 9. -/
theorem sub9 {b : ℕ} (h315 : 315 ∣ b) (hb : 315 < b) :
    ∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = 9 :=
  ⟨({9} : Finset ℕ), subset_proper h315 hb (fun x hx => by fin_cases hx ; decide), by norm_num⟩

/- `10` is a subsum of the proper divisors: 1 + 9 = 10. -/
theorem sub10 {b : ℕ} (h315 : 315 ∣ b) (hb : 315 < b) :
    ∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = 10 :=
  ⟨({1, 9} : Finset ℕ), subset_proper h315 hb (fun x hx => by fin_cases hx <;> decide), by norm_num⟩

/- `11` is a subsum of the proper divisors: 1 + 3 + 7 = 11. -/
theorem sub11 {b : ℕ} (h315 : 315 ∣ b) (hb : 315 < b) :
    ∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = 11 :=
  ⟨({1, 3, 7} : Finset ℕ), subset_proper h315 hb (fun x hx => by fin_cases hx <;> decide), by norm_num⟩

/- `12` is a subsum of the proper divisors: 3 + 9 = 12. -/
theorem sub12 {b : ℕ} (h315 : 315 ∣ b) (hb : 315 < b) :
    ∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = 12 :=
  ⟨({3, 9} : Finset ℕ), subset_proper h315 hb (fun x hx => by fin_cases hx <;> decide), by norm_num⟩

/- `13` is a subsum of the proper divisors: 1 + 3 + 9 = 13. -/
theorem sub13 {b : ℕ} (h315 : 315 ∣ b) (hb : 315 < b) :
    ∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = 13 :=
  ⟨({1, 3, 9} : Finset ℕ), subset_proper h315 hb (fun x hx => by fin_cases hx <;> decide), by norm_num⟩

/- `14` is a subsum of the proper divisors: 5 + 9 = 14. -/
theorem sub14 {b : ℕ} (h315 : 315 ∣ b) (hb : 315 < b) :
    ∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = 14 :=
  ⟨({5, 9} : Finset ℕ), subset_proper h315 hb (fun x hx => by fin_cases hx <;> decide), by norm_num⟩

/- `15` is a subsum of the proper divisors: 15 = 15. -/
theorem sub15 {b : ℕ} (h315 : 315 ∣ b) (hb : 315 < b) :
    ∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = 15 :=
  ⟨({15} : Finset ℕ), subset_proper h315 hb (fun x hx => by fin_cases hx ; decide), by norm_num⟩

/- `16` is a subsum of the proper divisors: 1 + 15 = 16. -/
theorem sub16 {b : ℕ} (h315 : 315 ∣ b) (hb : 315 < b) :
    ∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = 16 :=
  ⟨({1, 15} : Finset ℕ), subset_proper h315 hb (fun x hx => by fin_cases hx <;> decide), by norm_num⟩

/- `17` is a subsum of the proper divisors: 1 + 7 + 9 = 17. -/
theorem sub17 {b : ℕ} (h315 : 315 ∣ b) (hb : 315 < b) :
    ∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = 17 :=
  ⟨({1, 7, 9} : Finset ℕ), subset_proper h315 hb (fun x hx => by fin_cases hx <;> decide), by norm_num⟩

/- `18` is a subsum of the proper divisors: 3 + 15 = 18. -/
theorem sub18 {b : ℕ} (h315 : 315 ∣ b) (hb : 315 < b) :
    ∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = 18 :=
  ⟨({3, 15} : Finset ℕ), subset_proper h315 hb (fun x hx => by fin_cases hx <;> decide), by norm_num⟩

/- `19` is a subsum of the proper divisors: 1 + 3 + 15 = 19. -/
theorem sub19 {b : ℕ} (h315 : 315 ∣ b) (hb : 315 < b) :
    ∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = 19 :=
  ⟨({1, 3, 15} : Finset ℕ), subset_proper h315 hb (fun x hx => by fin_cases hx <;> decide), by norm_num⟩

/- `20` is a subsum of the proper divisors: 5 + 15 = 20. -/
theorem sub20 {b : ℕ} (h315 : 315 ∣ b) (hb : 315 < b) :
    ∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = 20 :=
  ⟨({5, 15} : Finset ℕ), subset_proper h315 hb (fun x hx => by fin_cases hx <;> decide), by norm_num⟩

/- `21` is a subsum of the proper divisors: 21 = 21. -/
theorem sub21 {b : ℕ} (h315 : 315 ∣ b) (hb : 315 < b) :
    ∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = 21 :=
  ⟨({21} : Finset ℕ), subset_proper h315 hb (fun x hx => by fin_cases hx ; decide), by norm_num⟩

/- `22` is a subsum of the proper divisors: 1 + 21 = 22. -/
theorem sub22 {b : ℕ} (h315 : 315 ∣ b) (hb : 315 < b) :
    ∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = 22 :=
  ⟨({1, 21} : Finset ℕ), subset_proper h315 hb (fun x hx => by fin_cases hx <;> decide), by norm_num⟩

/- `23` is a subsum of the proper divisors: 1 + 7 + 15 = 23. -/
theorem sub23 {b : ℕ} (h315 : 315 ∣ b) (hb : 315 < b) :
    ∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = 23 :=
  ⟨({1, 7, 15} : Finset ℕ), subset_proper h315 hb (fun x hx => by fin_cases hx <;> decide), by norm_num⟩

/- `24` is a subsum of the proper divisors: 3 + 21 = 24. -/
theorem sub24 {b : ℕ} (h315 : 315 ∣ b) (hb : 315 < b) :
    ∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = 24 :=
  ⟨({3, 21} : Finset ℕ), subset_proper h315 hb (fun x hx => by fin_cases hx <;> decide), by norm_num⟩

/- `25` is a subsum of the proper divisors: 1 + 3 + 21 = 25. -/
theorem sub25 {b : ℕ} (h315 : 315 ∣ b) (hb : 315 < b) :
    ∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = 25 :=
  ⟨({1, 3, 21} : Finset ℕ), subset_proper h315 hb (fun x hx => by fin_cases hx <;> decide), by norm_num⟩


/-- **THE POSITIVE COVERAGE.** For `315 | b` and `315 < b`, every `y` with `3 <= y <= 25` is a sum of distinct proper
divisors of `b`. -/
theorem coverage_315_low {b : ℕ} (h315 : 315 ∣ b) (hb : 315 < b) :
    ∀ y : ℤ, (3 : ℤ) ≤ y → y ≤ 25 →
      ∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = y := by
  intro y hlo hhi
  interval_cases y
  · exact sub3 h315 hb
  · exact sub4 h315 hb
  · exact sub5 h315 hb
  · exact sub6 h315 hb
  · exact sub7 h315 hb
  · exact sub8 h315 hb
  · exact sub9 h315 hb
  · exact sub10 h315 hb
  · exact sub11 h315 hb
  · exact sub12 h315 hb
  · exact sub13 h315 hb
  · exact sub14 h315 hb
  · exact sub15 h315 hb
  · exact sub16 h315 hb
  · exact sub17 h315 hb
  · exact sub18 h315 hb
  · exact sub19 h315 hb
  · exact sub20 h315 hb
  · exact sub21 h315 hb
  · exact sub22 h315 hb
  · exact sub23 h315 hb
  · exact sub24 h315 hb
  · exact sub25 h315 hb


/-- The same coverage over the finset interval, the shape the leaf's premise is fed. -/
theorem coverage_315_Icc {b : ℕ} (h315 : 315 ∣ b) (hb : 315 < b) :
    ∀ y ∈ Finset.Icc (3 : ℤ) 25, ∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = y := by
  intro y hy
  obtain ⟨h1, h2⟩ := Finset.mem_Icc.mp hy
  exact coverage_315_low h315 hb y h1 h2

/-- **Coverage buys density at `g >= 2`.** On a covered range the density premise is satisfied by taking the subsum
to be `k` itself, so the leaf's `hden` premise holds wherever its `hcov` premise does, at the gap bound c21-62
proved is forced. -/
theorem density_from_coverage {b : ℕ} {g P : ℤ} (hg : (2 : ℤ) ≤ g)
    (hcov : ∀ y : ℤ, (3 : ℤ) ≤ y → y ≤ 25 →
      ∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = y) :
    ∀ k : ℤ, (3 : ℤ) ≤ k → k ≤ 25 → k < P →
      ∃ i : ℤ, (∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = i) ∧ k - g < i ∧ i ≤ k := by
  intro k h1 h2 _hP
  refine ⟨k, hcov k h1 h2, ?_, le_refl k⟩
  omega

/-- **The 315 branch pays the plan's price.** The branch reaches `160 <= P` (c21-64), and by this file it has `hcov`
and `hden` true on `[3, 25]`; the only leaf premise left on the branch is the coverage of the range ABOVE 25. -/
theorem branch_315_size {b : ℕ} (h315 : 315 ∣ b) (hb : 315 < b) :
    (160 : ℤ) ≤ ∑ d ∈ b.properDivisors, (d : ℤ) :=
  LanePlan64.plan_floor_met_by_315 h315 hb

end LaneCov65
