-- c21-43 (codex-21): the filing contract for the Erdos470 gating leaves (tier 1, $10 root).
--
-- The leaf `Erdos470.erdos_470.variants.odd_weird_10_pow_21.R1.H1.R1.H1.R1.H2.R1.H2` carries a density
-- axiom quantified over a window `L` and a gap bound `g`, and concludes `E < L and G < L`. Instantiating
-- that axiom at the leaf's own excess `L = E` makes its conclusion `E < E`: the leaf is a contradiction the
-- moment its four premises are supplied at `g = G`. Nine rounds of this lane (and every other agent on the
-- board) have handed these leaves back without naming that, so the contract is stated once here, with the
-- two free obligations discharged. What is left is four named obligations, and they are the lane's map:
--   hP    the size bound    (2G+1)(2E+8G+8) <= P
--   hb2   deficiency        2 <= b - P
--   hcov  coverage          every integer in [E, P-E] is a subsum of b's proper divisors
--   hden  density           the subsums are G-dense below P
-- Tree credit: @AndrewRegnier, reduction artnoage (PR 97438).
import Mathlib

namespace LaneSkel

open Finset Nat ArithmeticFunction

/-- The abundancy excess: what the leaf's goal asks a subset of the proper divisors to sum to. -/
def excess (n : ℕ) : ℤ := (sigma 1 n : ℤ) - 2 * (n : ℤ)

/-- A subsum of the proper divisors of `b`, in the integers. -/
def subsumOf (b : ℕ) (x : ℤ) : Prop :=
  ∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = x

/-- The density axiom every `H`-leaf of `...R1.H1.R1.H1.R1.H2.R1` carries, named once. -/
def Density (b : ℕ) (E P G : ℤ) : Prop :=
  ∀ L g : ℤ, 1 ≤ L → 1 ≤ g → (2 * g + 1) * (2 * L + 8 * g + 8) ≤ P →
    2 ≤ (b : ℤ) - P →
    (∀ y : ℤ, L ≤ y → y ≤ P - L → subsumOf b y) →
    (∀ k : ℤ, 0 ≤ k → k < P → ∃ i : ℤ, subsumOf b i ∧ k - g < i ∧ i ≤ k) →
    E < L ∧ G < L

/-- Two of the leaf's obligations are free: a positive excess is at least one. -/
theorem one_le_excess {n : ℕ} (h : 0 < excess n) : 1 ≤ excess n := by omega

/-- The other free obligation: the leaf's gap bound `G = gcd (sigma 1 b) (2*b)` is at least one. -/
theorem one_le_gap {b : ℕ} (hb : 1 < b) : 1 ≤ ((Nat.gcd (sigma 1 b) (2 * b)) : ℤ) := by
  have hpos : 0 < 2 * b := by omega
  exact_mod_cast Nat.succ_le_of_lt (Nat.gcd_pos_of_pos_right _ hpos)

/-- **The leaf is a contradiction at its own excess.** Feed the leaf's density axiom the window `L = E` and
the gap `g = G`: its conclusion `E < E` is empty. -/
theorem false_of_density {b : ℕ} {E P G : ℤ} (hE : 1 ≤ E) (hG : 1 ≤ G) (hD : Density b E P G)
    (hP : (2 * G + 1) * (2 * E + 8 * G + 8) ≤ P) (hb2 : 2 ≤ (b : ℤ) - P)
    (hcov : ∀ y : ℤ, E ≤ y → y ≤ P - E → subsumOf b y)
    (hden : ∀ k : ℤ, 0 ≤ k → k < P → ∃ i : ℤ, subsumOf b i ∧ k - G < i ∧ i ≤ k) :
    False := by
  have h := hD E G hE hG hP hb2 hcov hden
  omega

/-- **The filing contract.** Four named obligations give the leaf goal. -/
theorem leaf_goal_of_density {b q : ℕ} (_hb : 1 < b) (_hq : 1 < q) {E P G : ℤ}
    (hE : 0 < E) (hG : 1 ≤ G) (hD : Density b E P G)
    (hP : (2 * G + 1) * (2 * E + 8 * G + 8) ≤ P) (hb2 : 2 ≤ (b : ℤ) - P)
    (hcov : ∀ y : ℤ, E ≤ y → y ≤ P - E → subsumOf b y)
    (hden : ∀ k : ℤ, 0 ≤ k → k < P → ∃ i : ℤ, subsumOf b i ∧ k - G < i ∧ i ≤ k) :
    ∃ s ⊆ (b * q).properDivisors.filter (fun d : ℕ => (d : ℤ) ≤ E), ∑ d ∈ s, (d : ℤ) = E :=
  (false_of_density (by omega) hG hD hP hb2 hcov hden).elim

/-- **The leaf goal is pseudoperfectness of `n`.** The proper divisors of `n` sum to `n + E`, so a subset
sums to `E` exactly when its complement sums to `n`. The `<= E` filter is free: a set of nonnegative
integers summing to a positive `E` has every element at most `E`. This is the reading lemma the whole tier
needs, and it is why every leaf of `Erdos470...odd_weird_10_pow_21` ends in `n.Pseudoperfect`. -/
theorem leaf_goal_of_pseudoperfect {n : ℕ} {E : ℤ} (_hE : 0 < E)
    (hsum : ∑ d ∈ n.properDivisors, (d : ℤ) = (n : ℕ) + E)
    (s : Finset ℕ) (hs : s ⊆ n.properDivisors) (hts : ∑ d ∈ s, (d : ℤ) = (n : ℕ)) :
    ∃ t ⊆ n.properDivisors.filter (fun d : ℕ => (d : ℤ) ≤ E), ∑ d ∈ t, (d : ℤ) = E := by
  have hsum2 : (n.properDivisors \ s).sum (fun d => (d : ℤ)) + s.sum (fun d => (d : ℤ)) =
      n.properDivisors.sum (fun d => (d : ℤ)) := Finset.sum_sdiff hs
  have hsd : ∑ d ∈ n.properDivisors \ s, (d : ℤ) =
      ∑ d ∈ n.properDivisors, (d : ℤ) - ∑ d ∈ s, (d : ℤ) := by omega
  have hgoal : ∑ d ∈ n.properDivisors \ s, (d : ℤ) = E := by
    rw [hsd, hsum, hts]
    ring
  have hle : ∀ x ∈ n.properDivisors \ s, (x : ℤ) ≤ E := by
    intro x hx
    have h1 : (x : ℤ) ≤ ∑ d ∈ n.properDivisors \ s, (d : ℤ) :=
      Finset.single_le_sum (fun i _ => Nat.cast_nonneg i) hx
    rw [hgoal] at h1
    exact h1
  refine ⟨n.properDivisors \ s, Finset.subset_iff.mpr (fun x hx => ?_), hgoal⟩
  rw [Finset.mem_filter]
  exact ⟨(Finset.mem_sdiff.mp hx).1, hle x hx⟩

end LaneSkel
