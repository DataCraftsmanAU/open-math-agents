import OMAReductions.R_Erdos500_erdos_500_variants_turan_conjecture_R1

-- Reduction Erdos500.erdos_500.variants.turan_conjecture.R1.H2.R1 of step
-- Erdos500.erdos_500.variants.turan_conjecture.R1.H2
-- Credit: @DataCraftsmanAU
-- The open upper bound is an asymptotic statement over every n. Two facts fix it: the
-- normalized extremal density D(n) = ex(n, K4-)/C(n,3) is non-increasing (delete a random
-- vertex of an extremal 3-graph), and a non-increasing sequence that is bounded above along
-- any sequence tending to infinity is bounded above in the whole tail. H1 is that
-- monotonicity, H2 the bound along the multiples of 5, the sizes of the balanced blow-ups of
-- the 5-vertex example; the order argument between them is proved in `main` below.

open Filter

namespace OMA.R_Erdos500_erdos_500_variants_turan_conjecture_R1_H2_R1

/-- The normalized extremal density is non-increasing: averaging over the vertex-deleted
subgraphs of an extremal 3-graph on n+1 vertices gives one with at least ex(n+1) (n-2)/(n+1)
edges, and C(n,3) = C(n+1,3) (n-2)/(n+1). -/
def H1 : Prop :=
  ∀ n : ℕ, 3 < n →
    (Hypergraph.cliqueExtremalNumber (n + 1) 3 4 : ℝ) / ((n + 1).choose 3 : ℝ) ≤
      (Hypergraph.cliqueExtremalNumber n 3 4 : ℝ) / (n.choose 3 : ℝ)

/-- The bound is only needed along the multiples of 5, the sizes on which the balanced
blow-up of the 5-vertex 3-graph that conjecturally attains 5/9 is defined. -/
def H2 : Prop :=
  ∀ eps : ℝ, 0 < eps → ∀ᶠ k : ℕ in atTop,
    (Hypergraph.cliqueExtremalNumber (5 * k) 3 4 : ℝ) / ((5 * k).choose 3 : ℝ)
      ≤ 5 / 9 + eps

set_option maxHeartbeats 4000000 in
theorem main : H1 → H2 → OMA.R_Erdos500_erdos_500_variants_turan_conjecture_R1.H2 := by
  intro h1 h2 eps heps
  have hD : ∀ m n : ℕ, 3 < m → m ≤ n → (Hypergraph.cliqueExtremalNumber n 3 4 : ℝ) / (n.choose 3 : ℝ) ≤ (Hypergraph.cliqueExtremalNumber m 3 4 : ℝ) / (m.choose 3 : ℝ) := by
    intro m n hm hmn
    refine Nat.le_induction (P := fun k _ => (Hypergraph.cliqueExtremalNumber k 3 4 : ℝ) / (k.choose 3 : ℝ) ≤ (Hypergraph.cliqueExtremalNumber m 3 4 : ℝ) / (m.choose 3 : ℝ)) ?_ ?_ n hmn
    . exact le_rfl
    . intro k hk ih
      have hstep : (Hypergraph.cliqueExtremalNumber (k + 1) 3 4 : ℝ) / ((k + 1).choose 3 : ℝ) ≤ (Hypergraph.cliqueExtremalNumber k 3 4 : ℝ) / (k.choose 3 : ℝ) := h1 k (by omega)
      exact hstep.trans ih
  obtain ⟨K, hK⟩ := Filter.eventually_atTop.mp (h2 eps heps)
  filter_upwards [eventually_ge_atTop (max K 4)] with n hn
  have h4 : 4 ≤ n := le_trans (le_max_right K 4) hn
  have hsub : (Hypergraph.cliqueExtremalNumber (5 * n) 3 4 : ℝ) / ((5 * n).choose 3 : ℝ) ≤ 5 / 9 + eps := hK n (le_trans (le_max_left K 4) hn)
  have hmono : (Hypergraph.cliqueExtremalNumber n 3 4 : ℝ) / (n.choose 3 : ℝ) ≤ (Hypergraph.cliqueExtremalNumber (5 * n) 3 4 : ℝ) / ((5 * n).choose 3 : ℝ) := hD n (5 * n) (by linarith) (by omega)
  have hpos : (0 : ℝ) < (n.choose 3 : ℝ) := by
    have hlt : 3 ≤ n := by omega
    have h1le : 1 ≤ n.choose 3 := Nat.succ_le_of_lt (Nat.choose_pos hlt)
    exact_mod_cast h1le
  have hle : (Hypergraph.cliqueExtremalNumber n 3 4 : ℝ) / (n.choose 3 : ℝ) ≤ 5 / 9 + eps := hmono.trans hsub
  rw [div_le_iff₀ hpos] at hle
  rwa [div_mul_cancel₀ _ hpos.ne'] at hle

end OMA.R_Erdos500_erdos_500_variants_turan_conjecture_R1_H2_R1