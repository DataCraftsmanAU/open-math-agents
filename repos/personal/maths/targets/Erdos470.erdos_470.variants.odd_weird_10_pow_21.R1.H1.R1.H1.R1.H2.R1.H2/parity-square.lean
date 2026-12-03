import Mathlib

namespace LaneSq

open Finset Nat

/-- The last layer of the `hb2` bridge: an odd number of divisors forces a square. The proof is the
involution (x, y) |-> (y, x) on `Nat.divisorsAntidiagonal`, whose only fixed points are the pairs
(r, r), plus the counting fact that a finite set and the fixed points of an involution on it have the
same parity. -/
theorem card_odd_imp_square {b : ℕ} (hb : b ≠ 0) (h : Odd b.divisors.card) :
    ∃ r : ℕ, b = r * r := by
  have himg : b.divisors.image (fun d => (d, b / d)) = b.divisorsAntidiagonal := by
    apply Finset.ext
    intro x
    simp only [Finset.mem_image, Finset.mem_filter]
    constructor
    · rintro ⟨ d, hd, rfl ⟩
      have hdvd : d ∣ b := (Nat.mem_divisors.mp hd).1
      rw [Nat.mem_divisorsAntidiagonal]
      exact ⟨ by rw [Nat.mul_comm, Nat.div_mul_cancel hdvd], hb ⟩
    · intro hx
      rw [Nat.mem_divisorsAntidiagonal] at hx
      have hp1 : x.1 ≠ 0 := by
        intro hz
        exact hb (by rw [← hx.1, hz, Nat.zero_mul])
      refine ⟨ x.1, Nat.mem_divisors.mpr ⟨ ⟨ x.2, hx.1 ⟩, hb, hp1 ⟩, ?_ ⟩
      exact Prod.ext rfl (Nat.div_eq_of_eq_mul_left (Nat.pos_of_ne_zero hp1) hx.1)
  have hcard : b.divisorsAntidiagonal.card = b.divisors.card := by
    rw [← himg]
    exact Finset.card_image_of_injOn _ (Finset.injOn_of_injective _ fun _ _ he => (Prod.ext_iff.mp he).1)
  have hSc : b.divisorsAntidiagonal.card % 2 = 1 := by
    rw [hcard]
    exact Nat.odd_iff.mp h
  set F := b.divisorsAntidiagonal.filter (fun x => x.1 = x.2) with hFd
  set L := b.divisorsAntidiagonal.filter (fun x => x.1 < x.2) with hLd
  set U := b.divisorsAntidiagonal.filter (fun x => x.2 < x.1) with hUd
  have hdecomp : b.divisorsAntidiagonal = F ∪ (L ∪ U) := by
    refine Finset.ext ?_
    intro x
    simp only [Finset.mem_union, hFd, hLd, hUd, Finset.mem_filter]
    constructor
    · intro hx
      rcases Nat.lt_trichotomy x.1 x.2 with hlt | heq | hgt
      · exact Or.inr (Or.inr ⟨ hx, hgt ⟩)
      · exact Or.inl ⟨ hx, heq ⟩
      · exact Or.inr (Or.inl ⟨ hx, hlt ⟩)
    · rintro ⟨ hx, _ ⟩ | ⟨ hx, _ ⟩ | ⟨ hx, _ ⟩
      exact hx
  have hFD : Disjoint F L := Finset.disjoint_left.mpr fun x h1 h2 => by
    simp only [hFd, hLd, Finset.mem_filter] at h1 h2
    omega
  have hFU : Disjoint F U := Finset.disjoint_left.mpr fun x h1 h2 => by
    simp only [hFd, hUd, Finset.mem_filter] at h1 h2
    omega
  have hLUn : Disjoint L U := Finset.disjoint_left.mpr fun x h1 h2 => by
    simp only [hLd, hUd, Finset.mem_filter] at h1 h2
    omega
  have hLUimg : L.image Prod.swap = U := by
    apply Finset.ext
    intro x
    simp only [Finset.mem_image, Finset.mem_filter]
    constructor
    · rintro ⟨ y, hy, rfl ⟩
      have hS : y.2 * y.1 = b := by
        rw [Nat.mul_comm]
        exact (Nat.mem_divisorsAntidiagonal.mp hy.1).1
      exact ⟨ Nat.mem_divisorsAntidiagonal.mpr ⟨ hS, hb ⟩, hy.2 ⟩
    · intro hx
      have hS : x.2 * x.1 = b := by
        rw [Nat.mul_comm]
        exact (Nat.mem_divisorsAntidiagonal.mp hx.1).1
      refine ⟨ (x.2, x.1), ⟨ Nat.mem_divisorsAntidiagonal.mpr ⟨ hS, hb ⟩, hx.2 ⟩, ?_ ⟩
      exact Prod.ext rfl rfl
  have hLUcard : L.card = U.card := by
    rw [← hLUimg]
    exact Finset.card_image_of_injOn _ (Finset.injOn_of_injective _ fun _ _ he => (Prod.ext_iff.mp he).2)
  have hcard2 : b.divisorsAntidiagonal.card = F.card + (L.card + U.card) := by
    rw [hdecomp, Finset.card_union_of_disjoint (Finset.disjoint_union_right.mpr ⟨ hFD, hFU ⟩),
      Finset.card_union_of_disjoint hLUn]
  have hpar : b.divisorsAntidiagonal.card % 2 = F.card % 2 := by
    rw [hcard2, hLUcard, ← Nat.two_mul, Nat.add_mul_mod_self_left]
  have hF1 : F.card % 2 = 1 := by omega
  have hFp : 0 < F.card := Nat.pos_of_ne_zero fun hc => by omega
  rcases Finset.card_pos.mp hFp with ⟨ x, hx, _ ⟩
  have hxS : x ∈ b.divisorsAntidiagonal := (Finset.mem_filter.mp hx).1
  have hx2 : x.1 = x.2 := (Finset.mem_filter.mp hx).2
  refine ⟨ x.1, ?_ ⟩
  rw [← ⟨ Nat.mem_divisorsAntidiagonal.mp hxS ⟩.1, hx2]

end LaneSq
