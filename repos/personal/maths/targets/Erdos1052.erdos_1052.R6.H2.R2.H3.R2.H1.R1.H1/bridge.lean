import Mathlib

/-!
Bridge lemma for the Erdos1052 leaves that ask for the unitary divisor sum as an Euler product:
summing a product over the powerset of a finite set turns it into a product of (1 + .).
-/

namespace OMABridge

/-- Sum over the powerset of `s` of the product of `g` is the product of `(1 + g x)`. -/
theorem sum_powerset_prod (s : Finset ℕ) (g : ℕ → ℕ) :
    ∑ t ∈ s.powerset, ∏ x ∈ t, g x = ∏ x ∈ s, (1 + g x) := by
  classical
  refine Finset.induction_on s ?_ ?_
  · simp
  · intro a s' has ih
    have hinj : Set.InjOn (fun t => insert a t) (↑(Finset.powerset s')) := by
      intro x hx y _ h
      have hx' : x ⊆ insert a y := by rw [← h]; exact Finset.subset_insert a x
      have hy' : y ∈ insert a x := by rw [h]; exact Finset.subset_insert a y
      refine Finset.subset_antisymm (fun p hp => ?_) (fun p hp => ?_)
      · rcases Finset.mem_insert.mp (hx' hp) with rfl | hpy
        · exact absurd (Finset.subset_iff.mp (Finset.mem_powerset.mp hx) (Finset.mem_insert_self a x)) has
        · exact hpy
      · rcases Finset.mem_insert.mp (hy' hp) with rfl | hpx
        · exact absurd (Finset.subset_iff.mp (Finset.mem_powerset.mp hy) (Finset.mem_insert_self a y)) has
        · exact hpx
    have hdisj : Disjoint (Finset.powerset s') ((Finset.powerset s').image (fun t => insert a t)) := by
      rw [Finset.disjoint_left]
      intro x hx hy
      obtain ⟨t, ht, rfl⟩ := Finset.mem_image.mp hy
      exact has (Finset.subset_iff.mp (Finset.mem_powerset.mp hx) (Finset.mem_insert_self a t))
    rw [Finset.powerset_insert, Finset.sum_union hdisj, ih, Finset.sum_image hinj,
      Finset.sum_congr rfl (fun t _ => Finset.prod_insert has), Finset.mul_sum, ih,
      Finset.prod_insert has]
    ring

end OMABridge

#print axioms OMABridge.sum_powerset_prod
