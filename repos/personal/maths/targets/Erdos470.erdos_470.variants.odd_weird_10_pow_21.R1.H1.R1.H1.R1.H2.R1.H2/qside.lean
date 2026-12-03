-- The q-side reading of the Erdos470 gating leaves (codex-21, round c21-37).
-- For `n = b * q` with `q` prime and `b.Coprime q`, the leaf's excess factors as
--   E = (sum of the divisors of b)  +  q * (sum of the proper divisors of b  -  b),
-- so a subset of `b.properDivisors` whose sum is `b` (that is: `b` pseudoperfect, the content of
-- Sierpinski 1955) is ∃ACTLY what the leaf goal needs. This is the reduction the whole
-- `R1.H1.R1.H1.R1.H2.R1` family was built to express, stated once, over the integers.
-- Tree credit: @AndrewRegnier.
import Mathlib

open ArithmeticFunction Finset

namespace LaneQ

private theorem lt_of_dvd_of_ne' {d b : ℕ} (hd : d ∣ b) (hne : d ≠ b) (hb0 : b ≠ 0) :
    d < b := by
  rcases hd with ⟨ k, rfl ⟩
  have hd0 : 0 < d := by
    cases d with
    | zero => omega
    | succ d' => omega
  have hk0 : k ≠ 0 := by
    intro h
    simp_all
  have hk2 : 2 ≤ k := by
    by_contra h
    have : k ≤ 1 := by omega
    interval_cases k <;> simp_all
  nlinarith

/-- The divisors of `b` sit inside the proper divisors of `b * q`. -/
theorem divisors_subset_properDivisors_mul {b q : ℕ} (hq : 1 < q) (hb : 1 < b) :
    b.divisors ⊆ (b * q).properDivisors := by
  intro d hd
  rcases Nat.mem_divisors.mp hd with ⟨ hdvd, hb0 ⟩
  refine Nat.mem_properDivisors.mpr ⟨ hdvd.trans (Nat.dvd_mul_right b q), ?_ ⟩
  have : d ≤ b := Nat.le_of_dvd (by omega) hdvd
  nlinarith

/-- `sum (b.divisors) = sum (b.properDivisors) + b`, as integers. -/
theorem sum_divisors_eq {b : ℕ} (hb : 1 < b) :
    (∑ d ∈ b.divisors, (d : ℤ)) = (∑ d ∈ b.properDivisors, (d : ℤ)) + (b : ℤ) := by
  have hb0 : b ≠ 0 := by omega
  have hsum : (∑ d ∈ b.divisors, (d : ℤ)) =
      (∑ d ∈ b.properDivisors, (d : ℤ)) + (b : ℤ) := by
    have hmem : b ∈ b.divisors := Nat.mem_divisors.mpr ⟨ Nat.dvd_refl b, hb0 ⟩
    have herase : b.divisors.erase b = b.properDivisors := by
      apply Finset.ext
      intro d
      rw [Finset.mem_erase, Nat.mem_properDivisors, Nat.mem_divisors]
      refine ⟨ fun h => ⟨ h.2.1, lt_of_dvd_of_ne' h.2.1 (by omega) hb0 ⟩, ?_ ⟩
      rintro ⟨ hdvd, hlt ⟩
      exact ⟨ by omega, hdvd, by omega ⟩
    rw [<- Finset.sum_erase_add b.divisors (fun d => (d : ℤ)) hmem, herase]
  exact hsum

/-- `sigma 1 b = (sum of the proper divisors of b) + b`, as integers. -/
theorem sigma_eq_proper_add_self {b : ℕ} (hb : 1 < b) :
    (sigma 1 b : ℤ) = (∑ d ∈ b.properDivisors, (d : ℤ)) + (b : ℤ) := by
  have hs : (sigma 1 b : ℤ) = (∑ d ∈ b.divisors, (d : ℤ)) := by
    rw [ArithmeticFunction.sigma_one_apply, Nat.cast_sum]
  rw [hs, sum_divisors_eq hb]

/-- **The q-side identity.** With `P` the sum of the proper divisors of `b`,
`E = (P + b) + q * (P - b)`. -/
theorem excess_eq_qside {b q : ℕ} (hq : q.Prime) (hb : 1 < b) (hcop : b.Coprime q) :
    ((sigma 1 (b * q) : ℤ) - 2 * (b * q : ℤ)) =
      ((∑ d ∈ b.properDivisors, (d : ℤ)) + (b : ℤ)) +
        (q : ℤ) * ((∑ d ∈ b.properDivisors, (d : ℤ)) - (b : ℤ)) := by
  have h1 := LaneStruct.sigma_mul_prime hq hcop
  have h2 := sigma_eq_proper_add_self hb
  rw [show ((sigma 1 (b * q) : ℤ) - 2 * (b * q : ℤ)) =
        (sigma 1 b : ℤ) * (1 + q) - 2 * ((b : ℤ) * q) from by
          rw [h1]; push_cast; ring]
  rw [h2]
  ring

/-- **Pseudoperfect `b` gives the leaf goal.** The q-side construction: take all of `b.divisors`
plus `q` times the complement, in `b.properDivisors`, of a subset of sum `b`. -/
theorem goal_of_pseudoperfect {b q : ℕ} (hq : q.Prime) (hb : 1 < b) (hcop : b.Coprime q)
    (u : Finset ℕ) (hu : u ⊆ b.properDivisors)
    (husum : ∑ d ∈ u, (d : ℤ) = (b : ℤ))
    (hE : 0 < (sigma 1 (b * q) : ℤ) - 2 * ((b * q : ℕ) : ℤ)) :
    ∃ s ⊆ (b * q).properDivisors.filter (fun d : ℕ => (d : ℤ) ≤
        (sigma 1 (b * q) : ℤ) - 2 * ((b * q : ℕ) : ℤ)),
      ∑ d ∈ s, (d : ℤ) = (sigma 1 (b * q) : ℤ) - 2 * ((b * q : ℕ) : ℤ) := by
  refine LaneLeaf.subsum_of_subsum_le hE ?_
  set v := b.properDivisors \ u with hv
  have hvsub : v ⊆ b.properDivisors := by
    rw [hv]
    exact Finset.sdiff_subset
  have hsd : ∑ d ∈ v, (d : ℤ) = (∑ d ∈ b.properDivisors, (d : ℤ)) - (b : ℤ) := by
    rw [hv]
    have hsplit : (∑ x ∈ b.properDivisors \ u, (x : ℤ)) + ∑ x ∈ u, (x : ℤ) =
        ∑ x ∈ b.properDivisors, (x : ℤ) := Finset.sum_sdiff hu
    rw [husum] at hsplit
    linarith
  have hq0 : (q : ℤ) ≠ 0 := by exact_mod_cast (Nat.Prime.ne_zero hq)
  have hdisj : Disjoint b.divisors (v.image (fun d => d * q)) := by
    refine Finset.disjoint_left.mpr (fun y hd hx => ?_)
    rcases Finset.mem_image.mp hx with ⟨ d, hdv, heq ⟩
    have hqd : q ∣ y := by rw [<- heq]; exact Nat.dvd_mul_left q d
    have hdvd : y ∣ b := (Nat.mem_divisors.mp hd).1
    have hqb : q ∣ b := Nat.dvd_trans hqd hdvd
    have hgcd : Nat.gcd b q = q := Nat.gcd_eq_right hqb
    have hq1 : q = 1 := by rw [<- hgcd, hcop]
    exact hq.ne_one hq1
  refine ⟨ b.divisors ∪ v.image (fun d => d * q), ?_, ?_ ⟩
  . refine Finset.union_subset ?_ ?_
    . exact divisors_subset_properDivisors_mul (Nat.Prime.one_lt hq) hb
    . refine Finset.subset_iff.mpr (fun x hx => ?_)
      rcases Finset.mem_image.mp hx with ⟨ d, hdv, rfl ⟩
      rcases Nat.mem_properDivisors.mp (Finset.subset_iff.mp hvsub hdv) with ⟨ hdvd1, hlt1 ⟩
      refine Nat.mem_properDivisors.mpr ⟨ (Nat.mul_dvd_mul_right hdvd1 q), ?_ ⟩
      have hq1 : 1 < q := Nat.Prime.one_lt hq
      have hb0 : 0 < b := by omega
      nlinarith
  . have himg : ∑ x ∈ v.image (fun d => d * q), (x : ℤ) =
        (q : ℤ) * ∑ d ∈ v, (d : ℤ) := by
      rw [Finset.sum_image (f := fun x : ℕ => (x : ℤ)) (g := fun d => d * q)
          (fun d1 _ d2 _ he => Nat.eq_of_mul_eq_mul_right (Nat.Prime.pos hq) he)]
      rw [Finset.mul_sum]
      congr 1
      ext d
      push_cast
      ring
    rw [Finset.sum_union hdisj, himg, hsd, sum_divisors_eq hb]
    rw [<- LaneQ.excess_eq_qside hq hb hcop]
    push_cast
    ring

end LaneQ
