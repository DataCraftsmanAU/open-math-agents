import Mathlib

namespace LaneSierp

open Finset Nat

/-- **The cofactor swap.** Put a divisor `a` into a feasible subsum set `S` and take `a`'s own proper
divisors out. If those all lie in `S`, the new sum is the old sum plus the deficiency of `a`. -/
theorem sum_cofactor_swap {a : ℕ} {S : Finset ℕ} (haN : a ∉ S)
    (hall : ∀ e ∈ a.properDivisors, e ∈ S) :
    ((S ∪ {a}) \ a.properDivisors).sum (fun x => x) = S.sum (fun x => x) + a - a.properDivisors.sum (fun x => x) := by
  have hdis : Disjoint S {a} := Finset.disjoint_singleton_right.mpr haN
  have hun : (S ∪ {a}).sum (fun x => x) = S.sum (fun x => x) + a := by
    rw [Finset.sum_union hdis, Finset.sum_singleton]
  have hsub : a.properDivisors ⊆ S ∪ {a} := by
    intro x hx
    rw [Finset.mem_union, Finset.mem_singleton]
    exact Or.inl (hall x hx)
  -- this pin states sum_sdiff in the additive form, not the subtraction form
  have hsd : ((S ∪ {a}) \ a.properDivisors).sum (fun x => x) + a.properDivisors.sum (fun x => x) =
      (S ∪ {a}).sum (fun x => x) := Finset.sum_sdiff hsub
  rw [hun] at hsd
  omega

/-- The swapped set is feasible: a set of proper divisors of `n`. -/
theorem cofactor_feasible {n a : ℕ} {S : Finset ℕ} (hS : S ⊆ n.properDivisors)
    (haA : a ∈ n.properDivisors) (hsub : a.properDivisors ⊆ n.properDivisors) :
    (S ∪ {a}) \ a.properDivisors ⊆ n.properDivisors := by
  intro x hx
  rw [Finset.mem_sdiff, Finset.mem_union, Finset.mem_singleton] at hx
  rcases hx with hxS | rfl
  · exact hS hxS
  · exact haA

/-- Proper divisors of a proper divisor, as the tier needs them. -/
theorem properDivisors_properDivisors_subset {n a : ℕ} (haA : a ∈ n.properDivisors) :
    a.properDivisors ⊆ n.properDivisors := by
  intro x hx
  exact Nat.mem_properDivisors.mpr
    ⟨Nat.dvd_trans (Nat.mem_properDivisors.mp hx).1 (Nat.mem_properDivisors.mp haA).1,
      Nat.lt_of_lt_of_le (Nat.mem_properDivisors.mp hx).2 (Nat.le_of_lt (Nat.mem_properDivisors.mp haA).2)⟩

/-- **The cofactor step.** Let `S` be maximal among the feasible subsums of the proper divisors of `n`, and
let `a` be a proper divisor outside `S` whose own proper divisors all lie in `S`. If `a` is deficient (its
proper-divisor sum falls short of `a`), then the gap of `S` is strictly below the deficiency of `a`: the
swap is feasible, so if the gap did not fall short the swap would still be feasible, and maximality would be
contradicted by the sum identity. This is the rung named `gap_lt_deficiency` in the lane's `engine.lean`, in
a form a leaf can cite on its own. -/
theorem gap_lt_deficiency {n a : ℕ} {S : Finset ℕ} (hS : S ⊆ n.properDivisors)
    (haA : a ∈ n.properDivisors) (haN : a ∉ S) (hSlt : S.sum (fun x => x) < n)
    (hmax : ∀ T ⊆ n.properDivisors, T.sum (fun x => x) ≤ n → T.sum (fun x => x) ≤ S.sum (fun x => x))
    (hall : ∀ e ∈ a.properDivisors, e ∈ S)
    (hdef : a.properDivisors.sum (fun x => x) < a) :
    n - S.sum (fun x => x) < a - a.properDivisors.sum (fun x => x) := by
  have hfeas := cofactor_feasible hS haA (properDivisors_properDivisors_subset haA)
  have hswap := sum_cofactor_swap haN hall
  by_contra hge
  have hle_n : ((S ∪ {a}) \ a.properDivisors).sum (fun x => x) ≤ n := by omega
  have hbest := hmax _ hfeas hle_n
  omega

/-- **The last rung, named.** `SierpinskiKey n` is the single statement standing between the maximal-subsum
argument and Sierpinski 1955 (a primitive abundant number is pseudoperfect): the gap of a maximal feasible
subsum divides `n`. It is the divisibility chain Mathlib lacks at this pin, and the tier's 33 open leaves all
reduce to it. -/
def SierpinskiKey (n : ℕ) : Prop :=
  ∀ S ⊆ n.properDivisors, 1 ∈ S → (S.sum (fun x => x) < n) →
    (∀ d ∈ n.properDivisors, d ∉ S → n - S.sum (fun x => x) < d) → (n - S.sum (fun x => x)) ∣ n

/-- **The gap case, closed by the key.** With `n - sum S` a divisor of `n`, the maximal set plus its own gap
is an exact cover, which is `Nat.Pseudoperfect`-material for every leaf of the tree. -/
theorem cover_of_gap_dvd {n : ℕ} {S : Finset ℕ} (hS : S ⊆ n.properDivisors)
    (h1 : 1 ∈ S) (hSlt : S.sum (fun x => x) < n) (haN : (n - S.sum (fun x => x)) ∉ S)
    (hkey : (n - S.sum (fun x => x)) ∣ n) :
    ∃ T ⊆ n.properDivisors, T.sum (fun x => x) = n := by
  have hpos : 0 < S.sum (fun x => x) := by
    calc (0 : ℕ) < 1 := by decide
      _ = (({1} : Finset ℕ)).sum (fun x => x) := by simp
      _ ≤ S.sum (fun x => x) := Finset.sum_le_sum_of_subset_of_nonneg
          (Finset.singleton_subset_iff.mpr h1) (fun i _ _ => Nat.zero_le i)
  have hlt : n - S.sum (fun x => x) < n := by omega
  have hm : n - S.sum (fun x => x) ∈ n.properDivisors := Nat.mem_properDivisors.mpr ⟨hkey, hlt⟩
  refine ⟨S ∪ {n - S.sum (fun x => x)}, Finset.union_subset hS (Finset.singleton_subset_iff.mpr hm), ?_⟩
  have hdis : Disjoint S {n - S.sum (fun x => x)} := Finset.disjoint_singleton_right.mpr haN
  have hsum : (S ∪ {n - S.sum (fun x => x)}).sum (fun x => x) =
      S.sum (fun x => x) + (n - S.sum (fun x => x)) := by
    rw [Finset.sum_union hdis, Finset.sum_singleton]
  rw [hsum]
  omega

end LaneSierp
