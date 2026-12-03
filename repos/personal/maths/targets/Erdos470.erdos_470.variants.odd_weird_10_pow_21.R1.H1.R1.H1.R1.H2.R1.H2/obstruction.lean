import Mathlib

namespace LaneObs

open Finset Nat

/-- `Complete s`: the completeness criterion the lane's coverage engine runs on. -/
def Complete (s : Finset ℕ) : Prop :=
  ∀ y ∈ s, y ≤ 1 + (s.filter (fun x => x < y)).sum id

/-- The smallest element at least two, whenever one exists. -/
theorem exists_min_ge_two {s : Finset ℕ} (h : ∃ x ∈ s, 2 ≤ x) :
    ∃ y ∈ s, 2 ≤ y ∧ ∀ z ∈ s, z < y → z ≤ 1 := by
  obtain ⟨x, hx, hx2⟩ := h
  classical
  have hne : (s.filter (fun z => 2 ≤ z)).Nonempty :=
    ⟨x, Finset.mem_filter.mpr ⟨hx, hx2⟩⟩
  obtain ⟨y, hy, hmin⟩ := (s.filter (fun z => 2 ≤ z)).exists_min_image id hne
  have hy1 : y ∈ s := (Finset.mem_filter.mp hy).1
  have hy2 : 2 ≤ y := (Finset.mem_filter.mp hy).2
  refine ⟨y, hy1, hy2, ?_⟩
  intro z hz hzy
  by_contra hcon
  have h2 : 2 ≤ z := by omega
  have hzz := hmin z (Finset.mem_filter.mpr ⟨hz, h2⟩)
  simp only [id_eq] at hzz
  omega

/-- Every divisor of an odd number is odd. -/
theorem odd_of_mem_properDivisors {b a : ℕ} (hb : Odd b) (h : a ∈ b.properDivisors) : Odd a := by
  have hd : a ∣ b := (Nat.mem_properDivisors.mp h).1
  obtain ⟨c, hc⟩ := hd
  rw [hc] at hb
  exact (Nat.odd_mul.mp hb).1

/-- **The obstruction.** For odd `b`, a complete subset of `b.properDivisors` has no element above one. The
smallest element at least two sees only `1` below it (the divisors of an odd number are odd, so the next one
up is at least three), and the criterion then asks `y ≤ 2` against an odd `y ≥ 3`. -/
theorem complete_le_one {b : ℕ} (hb : Odd b) {s : Finset ℕ} (hsub : s ⊆ b.properDivisors)
    (hc : Complete s) : ∀ x ∈ s, x ≤ 1 := by
  intro x hx
  by_contra hcon
  have hx2 : 2 ≤ x := by omega
  obtain ⟨y, hy, hy2, hbelow⟩ := exists_min_ge_two ⟨x, hx, hx2⟩
  have hyodd : Odd y := odd_of_mem_properDivisors hb (hsub hy)
  have hym : y % 2 = 1 := Nat.odd_iff.mp hyodd
  have hy3 : 3 ≤ y := by omega
  have hfin : s.filter (fun z => z < y) ⊆ {1} := by
    intro z hz
    have hz' := Finset.mem_filter.mp hz
    have hz1 : z ≤ 1 := hbelow z hz'.1 hz'.2
    have hpos : 0 < z := Nat.pos_of_mem_properDivisors (hsub hz'.1)
    have hzeq : z = 1 := by omega
    exact Finset.mem_singleton.mpr hzeq
  have hsum1 : (s.filter (fun z => z < y)).sum id ≤ 1 :=
    calc (s.filter (fun z => z < y)).sum id
        ≤ (({1} : Finset ℕ)).sum id :=
          Finset.sum_le_sum_of_subset_of_nonneg hfin (fun i _ _ => Nat.zero_le i)
      _ = 1 := by decide
  have h := hc y hy
  omega

/-- The sum a complete subset of an odd number's proper divisors can reach is one. -/
theorem sum_le_one {b : ℕ} (hb : Odd b) {s : Finset ℕ} (hsub : s ⊆ b.properDivisors)
    (hc : Complete s) : (s.sum id) ≤ 1 := by
  have hle := complete_le_one hb hsub hc
  have hfin : s ⊆ {1} := by
    intro x hx
    have h1 := hle x hx
    have hpos : 0 < x := Nat.pos_of_mem_properDivisors (hsub hx)
    have hxeq : x = 1 := by omega
    exact Finset.mem_singleton.mpr hxeq
  calc s.sum id ≤ (({1} : Finset ℕ)).sum id :=
      Finset.sum_le_sum_of_subset_of_nonneg hfin (fun i _ _ => Nat.zero_le i)
    _ = 1 := by decide

/-- **The route is closed.** No complete subset of an odd number's proper divisors reaches a target of two
or more, so neither of the premises coverage.lean asks for (`P ≤ sum S` for the density,
`P - E ≤ sum S` for the coverage) can ever be supplied this way. -/
theorem no_complete_set_reaching {b T : ℕ} (hb : Odd b) (hT : 2 ≤ T) :
    ¬ ∃ s : Finset ℕ, s ⊆ b.properDivisors ∧ Complete s ∧ T ≤ s.sum id := by
  rintro ⟨s, hsub, hc, hT'⟩
  have h1 := sum_le_one hb hsub hc
  omega

/-- Oddness survives the tree's `q`-multiplication, so the closure covers the leaf's `b * q` as well. -/
theorem no_complete_set_reaching_mul {b q T : ℕ} (hb : Odd b) (hq : Odd q) (hT : 2 ≤ T) :
    ¬ ∃ s : Finset ℕ, s ⊆ (b * q).properDivisors ∧ Complete s ∧ T ≤ s.sum id :=
  no_complete_set_reaching (Nat.odd_mul.mpr ⟨hb, hq⟩) hT

end LaneObs
