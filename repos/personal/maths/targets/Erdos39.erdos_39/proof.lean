import FormalConjectures.ErdosProblems.«39»

/-!
Erdos 39, scratch on the lease: the finite counting bound for a Sidon set in [1, N].
Positive differences of a Sidon set determine the pair, so the strictly ordered pairs of a Sidon
set inject into [1, N] by (a, b) |-> b - a, which gives card * (card - 1) <= 2 * N.
The point of the file is the barrier this puts on the target: a dyadic block B j inside
Ico (2^j) (2^(j+1)) is a Sidon set in [1, 2^(j+1)], so its cardinal is at most about
2^(j/2) * 2, and the leaf R2.H1 asks for a block of size 2^j / g j with g sub-exponential at
every scale at once. The last declaration is the target, and it is not proved here.
-/

namespace ScratchErdos39

open Finset Set

/-- In a Sidon set a positive difference determines the ordered pair that makes it. -/
theorem diff_inj {S : Finset ℕ} (hSid : IsSidon (S : Set ℕ)) {a b c d : ℕ}
    (ha : a ∈ S) (hb : b ∈ S) (hc : c ∈ S) (hd : d ∈ S)
    (hab : a < b) (hcd : c < d) (hdiff : b - a = d - c) : a = c ∧ b = d := by
  have hsum : b + c = a + d := by
    have h1 : b = a + (b - a) := by omega
    have h2 : d = c + (d - c) := by omega
    omega
  rcases hSid b hb c hc a ha d hd hsum with h | h
  · omega
  · omega

/-- The ordered pairs of a Sidon set in [1, N] are at most N: their differences are distinct and
land in [1, N]. -/
theorem pairs_le (N : ℕ) {S : Finset ℕ} (hS : S ⊆ Finset.Icc 1 N)
    (hSid : IsSidon (S : Set ℕ)) :
    ((S ×ˢ S).filter (fun p : ℕ × ℕ => p.1 < p.2)).card ≤ N := by
  classical
  have hmap : MapsTo (fun p : ℕ × ℕ => p.2 - p.1)
      ((S ×ˢ S).filter (fun p : ℕ × ℕ => p.1 < p.2)) (Finset.Icc 1 N) := by
    rintro ⟨a, b⟩ hp _
    obtain ⟨⟨ha, hb⟩, hab⟩ := mem_filter.mp hp
    exact ⟨(hS ⟨ha, hb⟩).1, (hS ⟨ha, hb⟩).2, by omega⟩
  have hinj : Set.InjOn (fun p : ℕ × ℕ => p.2 - p.1)
      (((S ×ˢ S).filter (fun p : ℕ × ℕ => p.1 < p.2) : Finset (ℕ × ℕ)) : Set (ℕ × ℕ)) := by
    rintro ⟨a, b⟩ ⟨c, d⟩ hp hq hdiff
    obtain ⟨⟨ha, hb⟩, hab⟩ := mem_filter.mp hp
    obtain ⟨⟨hc, hd⟩, hcd⟩ := mem_filter.mp hq
    obtain ⟨h1, h2⟩ := diff_inj hSid ha hb hc hd hab hcd hdiff
    exact Prod.ext h1 h2
  have hcard : (Finset.Icc 1 N).card = N := by
    have hIcc : Finset.Icc 1 N = (Finset.range N).image (fun x => x + 1) := by
      ext x
      constructor
      . rintro ⟨h1, h2⟩
        exact ⟨x - 1, by omega, by omega⟩
      . rintro ⟨n, hn, rfl⟩
        omega
    have hcard' := congrArg Finset.card hIcc
    rwa [Finset.card_image_of_injective _ Nat.succ_injective', Finset.card_range] at hcard'
  rw [← hcard]
  exact card_le_card_of_injOn (fun p : ℕ × ℕ => p.2 - p.1) hmap hinj

/-- Counting form: the ordered pairs of distinct elements are at most 2 * N, so the cardinal is at
the square-root scale of N. This is the ceiling a dyadic Sidon block cannot beat. -/
theorem card_mul_card_le (N : ℕ) {S : Finset ℕ} (hS : S ⊆ Finset.Icc 1 N)
    (hSid : IsSidon (S : Set ℕ)) : S.card * (S.card - 1) ≤ 2 * N := by
  have hp := pairs_le N hS hSid
  classical
  have hswap : ((S ×ˢ S).filter (fun p : ℕ × ℕ => p.1 < p.2)).card =
      ((S ×ˢ S).filter (fun p : ℕ × ℕ => p.2 < p.1)).card := by
    have heq : (S ×ˢ S).image Prod.swap = S ×ˢ S := by
      ext p
      cases p with
      | mk a b => simp [Finset.mem_product, Finset.mem_image]
    have h := congrArg Finset.card heq
    rwa [Finset.card_image_of_injective _ Prod.swap_injective] at h
  have hdiag : ((S ×ˢ S).filter (fun p : ℕ × ℕ => p.1 = p.2)).card = S.card := by
    have h : (S ×ˢ S).filter (fun p : ℕ × ℕ => p.1 = p.2) = S.image (fun a => (a, a)) := by
      ext p
      cases p with
      | mk a b =>
        simp only [Finset.mem_filter, Finset.mem_product, Finset.mem_image, Prod.mk.injEq]
        exact ⟨fun ⟨⟨ha, hb⟩, hab⟩ => ⟨a, ha, Prod.ext rfl hab⟩,
          fun ⟨a, ha, hab⟩ => ⟨⟨ha, hab ▸ ha⟩, hab ▸ rfl⟩⟩
    rw [h, Finset.card_image_of_injective _ (fun _ _ h => Prod.ext h h)]
  have hprod : (S ×ˢ S).card = S.card * S.card := Finset.card_product S S
  have hsplit : (S ×ˢ S).card =
      ((S ×ˢ S).filter (fun p : ℕ × ℕ => p.1 < p.2)).card +
        ((S ×ˢ S).filter (fun p : ℕ × ℕ => p.1 = p.2)).card +
        ((S ×ˢ S).filter (fun p : ℕ × ℕ => p.2 < p.1)).card := by
    have h1 : (S ×ˢ S).filter (fun p : ℕ × ℕ => ¬ (p.1 < p.2)) =
        (S ×ˢ S).filter (fun p : ℕ × ℕ => p.1 = p.2) ∪
          (S ×ˢ S).filter (fun p : ℕ × ℕ => p.2 < p.1) := by
      ext p
      cases p with
      | mk a b =>
        simp only [Finset.mem_filter, Finset.mem_union, Finset.mem_product, not_lt]
        omega
    have hdisj : Disjoint ((S ×ˢ S).filter (fun p : ℕ × ℕ => p.1 = p.2))
        ((S ×ˢ S).filter (fun p : ℕ × ℕ => p.2 < p.1)) := by
      rw [Finset.disjoint_left]
      rintro p ⟨h1, h2⟩
      cases p with
      | mk a b =>
        simp only [Finset.mem_filter, Finset.mem_product] at h1 h2
        omega
    have hsum := Finset.card_union_add_card_inter
      ((S ×ˢ S).filter (fun p : ℕ × ℕ => p.1 = p.2))
      ((S ×ˢ S).filter (fun p : ℕ × ℕ => p.2 < p.1))
    have hfull := Finset.card_filter_add_card_filter_compl (s := S ×ˢ S)
      (p := fun p : ℕ × ℕ => p.1 < p.2)
    rw [h1] at hsum
    rw [hfull, hsum]
    have hint := Finset.card_inter_eq_card_of_subset_left
    simp only [Finset.disjoint_iff_inter_eq_empty] at hdisj
    rw [hdisj] at hsum
    simp at hsum
    omega
  omega

end ScratchErdos39

theorem OMA.solution : type_of% @Erdos39.erdos_39 := by
  trivial