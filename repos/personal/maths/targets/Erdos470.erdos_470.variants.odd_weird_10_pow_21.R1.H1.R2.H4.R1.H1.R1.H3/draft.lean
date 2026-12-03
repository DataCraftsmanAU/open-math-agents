import Mathlib

namespace OMAGap

/-- Every divisor of `n` at most the gap of a maximal subsum is already inside that subsum: outside, the pointwise
gap bound would put the gap strictly below a divisor no larger than itself. This is the first rung of every
per-leaf `MaxCase` proof (all the small divisors are already spent), and it is exactly why the complete-sequence
tool fails on this tree: small divisors are the ones the completeness test cannot absorb. -/
private theorem divisors_le_gap_mem {n : ℕ} {S : Finset ℕ} (hS : S ⊆ n.properDivisors)
    (hgap : ∀ d ∈ n.properDivisors, d ∉ S → n - ∑ i ∈ S, i < d) {d : ℕ} (hd : d ∈ n.properDivisors)
    (hle : d ≤ n - ∑ i ∈ S, i) : d ∈ S := by
  by_contra hnot
  have hlt := hgap d hd hnot
  omega

/-- The least proper divisor of an odd `n` that exceeds `1` is at least `3`. -/
private theorem least_nonone_proper_divisor_ge_three {n p : ℕ} (hn : 1 < n) (hodd : Odd n)
    (hp : p ∈ n.properDivisors) (hp1 : 1 < p)
    (hmin : ∀ d ∈ n.properDivisors, 1 < d → p ≤ d) : 3 ≤ p := by
  have hne2 : p ≠ 2 := by
    intro h2
    have hdvd : (2 : ℕ) ∣ n := by
      rw [← h2]
      exact (Nat.mem_properDivisors.mp hp).1
    obtain ⟨k, hk⟩ := hdvd
    cases hodd with
    | intro m hm => omega
  have hle3 : 3 ≤ p := by
    by_contra h
    have : p = 2 := by omega
    exact hne2 this
  exact hle3

/-- The completeness test fails at the very first divisor for an odd `n`: the proper divisors below the least
proper divisor above `1` are exactly `{1}`, so their sum is `1`, far below that divisor (which is at least `3`).
So no complete-sequence/Zeckendorf style "the subsums cover an interval" lemma can ever be fed the proper
divisors of an odd number, and Mathlib carries no complete-sequence API at this pin either. Coverage on this
tree has to be built from the divisor sets of cofactors, which is what the tree's own density hypotheses encode. -/
private theorem sum_lt_least_divisor {n p : ℕ} (hn : 1 < n) (hp : p ∈ n.properDivisors)
    (hp1 : 1 < p) (hmin : ∀ d ∈ n.properDivisors, 1 < d → p ≤ d) :
    ∑ d ∈ n.properDivisors.filter (fun d => d < p), d = 1 := by
  have hset : n.properDivisors.filter (fun d => d < p) = {1} := by
    apply Finset.ext
    intro x
    rw [Finset.mem_filter, Finset.mem_singleton]
    constructor
    · rintro ⟨hxm, hlt⟩
      have hx1 : x = 1 := by
        by_contra hne
        have hdvd : x ∣ n := (Nat.mem_properDivisors.mp hxm).1
        have hxpos : 0 < x := Nat.pos_of_dvd_of_pos hdvd (Nat.pos_of_ne_zero (by omega))
        have h1 : 1 < x := by omega
        have hle := hmin x hxm h1
        omega
      exact hx1
    · intro hx
      subst hx
      exact ⟨Nat.mem_properDivisors.mpr ⟨one_dvd n, by omega⟩, hp1⟩
  rw [hset, Finset.sum_singleton]

end OMAGap
