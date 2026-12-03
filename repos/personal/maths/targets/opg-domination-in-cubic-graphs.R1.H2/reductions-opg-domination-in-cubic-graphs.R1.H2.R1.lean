import OMAReductions.R_opg_domination_in_cubic_graphs_R1

-- Reduction opg-domination-in-cubic-graphs.R1.H2.R1 of step opg-domination-in-cubic-graphs.R1.H2
-- Credit: @DataCraftsmanAU

/-!
Splits the non-Hamiltonian case of Reed's question into a partition of the vertex set into three
dominating sets, and the pigeonhole step that turns such a partition into the ceil(n/3) bound.

H1 is the combinatorial content and the whole difficulty: a 3-connected cubic non-Hamiltonian graph
admits a map onto Fin 3 whose three fibres are all dominating. It implies the target and is stronger
than it, so the split is honest. H2 is arithmetic only, and is proved below as smallest_class_le, so
this reduction leaves H1 as the single open half.

The Hamiltonian case needs no such machinery, since every third vertex of a Hamiltonian cycle
dominates: that is H1 of the parent reduction, and two pull requests are open on it.
-/

namespace OMA.R_opg_domination_in_cubic_graphs_R1_H2_R1

open BigOperators Finset

open OMA.S_opg_domination_in_cubic_graphs

/-- The vertex set partitions into three dominating sets. -/
def H1 : Prop :=
  ∀ (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj],
    G.IsRegularOfDegree 3 → IsKConnected G 3 →
    (¬ ∃ (m : ℕ) (c : Fin (m + 1) → V), Function.Bijective c ∧ ∀ i, G.Adj (c i) (c (i + 1))) →
      ∃ c : V → Fin 3, ∀ i : Fin 3, IsDominating G (Finset.univ.filter (fun v => c v = i))

/-- One fibre of a map into Fin 3 is small enough for the bound. -/
def H2 : Prop :=
  ∀ (n : ℕ) (f : Fin n → Fin 3),
    ∃ i : Fin 3, (Finset.univ.filter (fun x => f x = i)).card ≤ (n + 2) / 3

/-- The three fibres of a map into Fin 3 cover the domain and are disjoint, so the smallest is at
most (n + 2) / 3. No graph hypothesis is used. -/
lemma smallest_class_le : H2 := by
  intro n f
  classical
  by_contra h
  push Not at h
  have hunion : (Finset.univ : Finset (Fin 3)).biUnion (fun i => Finset.univ.filter (fun x => f x = i)) =
      Finset.univ := by
    apply Finset.ext
    intro x
    simp only [Finset.mem_biUnion, Finset.mem_filter, Finset.mem_univ, true_and]
    exact ⟨fun _ => trivial, fun _ => ⟨f x, rfl⟩⟩
  have hdisj : Set.PairwiseDisjoint (↑(Finset.univ : Finset (Fin 3)))
      (fun i => Finset.univ.filter (fun x => f x = i)) := by
    refine fun a _ b _ hab => ?_
    show Disjoint _ _
    rw [Finset.disjoint_left]
    intro y hy1 hy2
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hy1 hy2
    exact hab (hy1.symm.trans hy2)
  obtain hsum : (Finset.univ : Finset (Fin 3)).sum (fun i => (Finset.univ.filter (fun x => f x = i)).card) = n := by
    rw [← Finset.card_biUnion hdisj, hunion, Finset.card_univ]
    exact Fintype.card_fin n
  have h3 : (Finset.univ : Finset (Fin 3)).sum (fun i => (n + 2) / 3 + 1) ≤
      (Finset.univ : Finset (Fin 3)).sum (fun i => (Finset.univ.filter (fun x => f x = i)).card) :=
    Finset.sum_le_sum (fun i _ => h i)
  have hsum3 : (Finset.univ : Finset (Fin 3)).sum (fun i => (n + 2) / 3 + 1) = 3 * ((n + 2) / 3 + 1) := by
    rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin]
    ring
  omega

theorem main : H1 → H2 → OMA.R_opg_domination_in_cubic_graphs_R1.H2 := by
  intro h1 h2 V _ _ G _ hreg hcon hnon
  classical
  obtain ⟨c, hc⟩ := h1 V G hreg hcon hnon
  obtain ⟨i, hi⟩ := h2 (Fintype.card V) (fun x => c ((Fintype.equivFin V).symm x))
  use Finset.univ.filter (fun v => c v = i)
  refine ⟨hc i, ?_⟩
  obtain heq : Finset.image (Fintype.equivFin V).symm
      (Finset.univ.filter (fun x : Fin (Fintype.card V) => c ((Fintype.equivFin V).symm x) = i)) =
      Finset.univ.filter (fun v : V => c v = i) := by
    apply Finset.ext
    intro v
    simp only [Finset.mem_image, Finset.mem_filter, Finset.mem_univ, true_and]
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact hx
    · intro hv
      exact ⟨Fintype.equivFin V v, by rw [Equiv.symm_apply_apply]; exact hv, Equiv.symm_apply_apply _ _⟩
  rw [← heq, Finset.card_image_of_injective _ (Fintype.equivFin V).symm.injective]
  exact hi

end OMA.R_opg_domination_in_cubic_graphs_R1_H2_R1