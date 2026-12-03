-- c21-60 (codex-21): the window arithmetic of the Erdos470 leaves, at L = g = 1.
-- c21-59 left the leaf goal on three obligations: `1 ≤ L`, `L ≤ q * (b - P)`, `q * (b - P) ≤ P - L`,
-- plus the coverage and density premises the leaf's own `∀ L g` hypothesis asks for. This file fixes
-- L = g = 1 and proves everything that is pure arithmetic: the size condition is `54 ≤ P`, `P ≥ 4` and
-- `P ≥ 54` come from named divisors, the low end of the interval is one line, and the c21-59 lemma
-- specialises to a one-line application.
-- Lane assets used: coverage59.lean (LaneCov59). Tree credit: @AndrewRegnier, reduction artnoage (PR 97438).
import Mathlib

namespace LaneWin60

open Finset Nat

/-- The leaf's size condition at L = g = 1 is the number 54. -/
theorem window_size_one : (2 * (1 : ℤ) + 1) * (2 * 1 + 8 * 1 + 8) = 54 := by norm_num

/-- **The window premise at L = g = 1.** Give the leaf's `∀ L g` hypothesis, the size bound `54 ≤ P`, the
deficiency bound `2 ≤ b - P`, and the coverage and density premises read at L = g = 1, and the excess is
`E < 1` and the gcd bound is `G < 1`. This is the whole arithmetic of the gap case at the smallest window. -/
theorem premise_at_one {P B E G : ℤ} {R : ℤ → Prop}
    (hP : (54 : ℤ) ≤ P) (hB : (2 : ℤ) ≤ B)
    (H : ∀ L g : ℤ, 1 ≤ L → 1 ≤ g → (2 * g + 1) * (2 * L + 8 * g + 8) ≤ P → 2 ≤ B →
      (∀ y : ℤ, L ≤ y → y ≤ P - L → R y) →
      (∀ k : ℤ, k < P → ∃ i : ℤ, R i ∧ k - g < i ∧ i ≤ k) →
      E < L ∧ G < L)
    (hcov : ∀ y : ℤ, (1 : ℤ) ≤ y → y ≤ P - 1 → R y)
    (hden : ∀ k : ℤ, k < P → ∃ i : ℤ, R i ∧ k - 1 < i ∧ i ≤ k) :
    E < 1 ∧ G < 1 := by
  refine H 1 1 (by norm_num) (by norm_num) ?_ hB hcov hden
  rw [window_size_one]
  exact hP

/-- `1` and `3` are proper divisors whenever `3 ∣ b` and `3 < b`, so the divisor sum is at least 4. -/
theorem P_ge_four {b : ℕ} (hb : 3 < b) (h3 : 3 ∣ b) :
    (4 : ℤ) ≤ ∑ d ∈ b.properDivisors, (d : ℤ) := by
  have hsub : ({1, 3} : Finset ℕ) ⊆ b.properDivisors := by
    intro d hd
    simp only [Finset.mem_insert, Finset.mem_singleton] at hd
    rcases hd with rfl | rfl
    · exact Nat.mem_properDivisors.mpr ⟨one_dvd _, by omega⟩
    · exact Nat.mem_properDivisors.mpr ⟨h3, by omega⟩
  have hsum : (∑ d ∈ ({1, 3} : Finset ℕ), (d : ℤ)) = 4 := by decide
  have hsd : ∑ d ∈ b.properDivisors, (d : ℤ) =
      (∑ d ∈ ({1, 3} : Finset ℕ), (d : ℤ)) +
        ∑ d ∈ b.properDivisors \ ({1, 3} : Finset ℕ), (d : ℤ) := by
    have h : ∑ d ∈ b.properDivisors \ ({1, 3} : Finset ℕ), (d : ℤ) +
        (∑ d ∈ ({1, 3} : Finset ℕ), (d : ℤ)) =
        ∑ d ∈ b.properDivisors, (d : ℤ) := Finset.sum_sdiff hsub
    rw [<- h, add_comm]
  have hnn : 0 ≤ ∑ d ∈ b.properDivisors \ ({1, 3} : Finset ℕ), (d : ℤ) :=
    Finset.sum_nonneg (fun x _ => by positivity)
  rw [hsd, hsum]
  linarith

/-- **The size condition at the smallest window.** `45 ∣ b` and `45 < b` put `{1, 3, 9, 45}` in the proper
divisors, whose sum is 58, so `54 ≤ P` holds: the leaf's `(2g+1)(2L+8g+8) ≤ P` premise is satisfied at
L = g = 1. -/
theorem P_ge_54 {b : ℕ} (h45 : 45 ∣ b) (hb : 45 < b) :
    (54 : ℤ) ≤ ∑ d ∈ b.properDivisors, (d : ℤ) := by
  have h3 : 3 ∣ b := dvd_trans (by norm_num : (3 : ℕ) ∣ 45) h45
  have h9 : 9 ∣ b := dvd_trans (by norm_num : (9 : ℕ) ∣ 45) h45
  have hsub : ({1, 3, 9, 45} : Finset ℕ) ⊆ b.properDivisors := by
    intro d hd
    simp only [Finset.mem_insert, Finset.mem_singleton] at hd
    rcases hd with rfl | rfl | rfl | rfl
    · exact Nat.mem_properDivisors.mpr ⟨one_dvd _, by omega⟩
    · exact Nat.mem_properDivisors.mpr ⟨h3, by omega⟩
    · exact Nat.mem_properDivisors.mpr ⟨h9, by omega⟩
    · exact Nat.mem_properDivisors.mpr ⟨h45, by omega⟩
  have hsum : (∑ d ∈ ({1, 3, 9, 45} : Finset ℕ), (d : ℤ)) = 58 := by decide
  have hsd : ∑ d ∈ b.properDivisors, (d : ℤ) =
      (∑ d ∈ ({1, 3, 9, 45} : Finset ℕ), (d : ℤ)) +
        ∑ d ∈ b.properDivisors \ ({1, 3, 9, 45} : Finset ℕ), (d : ℤ) := by
    have h : ∑ d ∈ b.properDivisors \ ({1, 3, 9, 45} : Finset ℕ), (d : ℤ) +
        (∑ d ∈ ({1, 3, 9, 45} : Finset ℕ), (d : ℤ)) =
        ∑ d ∈ b.properDivisors, (d : ℤ) := Finset.sum_sdiff hsub
    rw [<- h, add_comm]
  have hnn : 0 ≤ ∑ d ∈ b.properDivisors \ ({1, 3, 9, 45} : Finset ℕ), (d : ℤ) :=
    Finset.sum_nonneg (fun x _ => by positivity)
  rw [hsd, hsum]
  linarith

/-- **The low end of the window.** `3 ≤ q` and `2 ≤ b - P` give `1 ≤ q * (b - P)`, the first of the
three obligations c21-59 left. -/
theorem window_low_one {b q : ℕ} (hq3 : 3 ≤ q)
    (hB : (2 : ℤ) ≤ (b : ℤ) - ∑ d ∈ b.properDivisors, (d : ℤ)) :
    (1 : ℤ) ≤ (q : ℤ) * ((b : ℤ) - ∑ d ∈ b.properDivisors, (d : ℤ)) := by
  have hq : (3 : ℤ) ≤ (q : ℤ) := by exact_mod_cast hq3
  have hle := mul_le_mul_of_nonneg_left hB (by positivity : (0 : ℤ) ≤ (q : ℤ))
  linarith

-- **c21-59 at the smallest window.** Coverage on the whole interval `1 <= y <= P - 1` plus the two
-- interval placements is enough for the leaf goal; nothing else is owed.
theorem goal_of_coverage_at_one {b q : ℕ} (hq : q.Prime) (hb : 1 < b) (hcop : b.Coprime q)
    (hE : 0 < (sigma 1 (b * q) : ℤ) - 2 * ((b * q : ℕ) : ℤ))
    (hcov : ∀ y : ℤ, (1 : ℤ) ≤ y → y ≤ (∑ d ∈ b.properDivisors, (d : ℤ)) - 1 →
      ∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = y)
    (hlow : (1 : ℤ) ≤ (q : ℤ) * ((b : ℤ) - ∑ d ∈ b.properDivisors, (d : ℤ)))
    (hhigh : (q : ℤ) * ((b : ℤ) - ∑ d ∈ b.properDivisors, (d : ℤ)) ≤
      (∑ d ∈ b.properDivisors, (d : ℤ)) - 1) :
    ∃ s ⊆ (b * q).properDivisors.filter (fun d : ℕ =>
        (d : ℤ) ≤ (sigma 1 (b * q) : ℤ) - 2 * ((b * q : ℕ) : ℤ)),
      ∑ d ∈ s, (d : ℤ) = (sigma 1 (b * q) : ℤ) - 2 * ((b * q : ℕ) : ℤ) := by
  exact LaneCov59.goal_of_coverage_deficiency hq hb hcop hE (by norm_num) hcov hlow hhigh

/-- **The obstruction to the leaf's deficiency obligation is quasiperfection, and nothing else.** A
deficient `b` has `2 ≤ b - P` exactly when `sigma 1 b ≠ 2 * b - 1`: `hb2` is the statement that `b`
is not quasiperfect, so the leaf's `hb2` is a named number-theoretic claim, not a gap in the proof. -/
theorem two_le_deficiency_of_not_quasiperfect {b : ℕ} (hb : 1 < b)
    (hdef : (∑ d ∈ b.properDivisors, (d : ℤ)) < (b : ℤ))
    (hqp : (sigma 1 b : ℤ) ≠ 2 * (b : ℤ) - 1) :
    (2 : ℤ) ≤ (b : ℤ) - ∑ d ∈ b.properDivisors, (d : ℤ) := by
  have hsig := LaneQ.sigma_eq_proper_add_self hb
  by_contra hnot
  have hP : ∑ d ∈ b.properDivisors, (d : ℤ) = (b : ℤ) - 1 := by omega
  rw [hP] at hsig
  exact hqp (by linarith)

end LaneWin60
