import Mathlib

-- c21-47 (codex-21): the parity bridge that the `hb2` obligation of the Erdos470 odd-weird leaves needs.
--
-- The leaf `Erdos470.erdos_470.variants.odd_weird_10_pow_21.R1.H1.R1.H1.R1.H2.R1.H2` owes `hb2`, the
-- statement that `b` is not an almost-perfect number: `2 <= (b : Z) - sum (b.properDivisors)`. The mod-13
-- refutation banked in `hb2.lean` (round c21-44) consumes the classical step "deficiency one makes an odd
-- `b` a square", and that step needs the parity facts proved here: an odd number has a divisor sum
-- congruent modulo two to its divisor COUNT, so an odd divisor sum forces an odd divisor count. Mathlib at
-- this pin has no `odd_sigma` / `odd_divisors_card` API (measured 2026-12-03 by a grep over the pinned
-- Mathlib tree), so the bridge is built over `Nat.divisors` sums only, and no `ArithmeticFunction.sigma`
-- appears: what `sigma 1` means at this pin is a separate question, recorded in the target note.
--
-- The last layer of the bridge is named at the foot of this file, with the pin facts that round needs.

namespace LaneParity

open Finset Nat

/-- Every divisor of an odd number is odd, so the sum of the divisors of `b` is congruent modulo two to
the NUMBER of divisors of `b`. -/
theorem sum_id_mod2 {b : ℕ} (hob : Odd b) :
    (b.divisors).sum id ≡ b.divisors.card [MOD 2] := by
  have hsum : (b.divisors).sum (fun _ => (1 : ℕ)) = b.divisors.card :=
    (Finset.card_eq_sum_ones _).symm
  have hcongr : (b.divisors).sum id ≡ (b.divisors).sum (fun _ => (1 : ℕ)) [MOD 2] := by
    refine Nat.ModEq.sum (s := b.divisors) ?_
    intro d hd
    have hdvd : d ∣ b := (Nat.mem_divisors.mp hd).1
    have hd1 : d % 2 = 1 := by
      by_contra h
      have hlt : d % 2 < 2 := Nat.mod_lt d (by omega : 0 < 2)
      have hd0 : d % 2 = 0 := by omega
      have he : (2 : ℕ) ∣ d := Nat.dvd_of_mod_eq_zero hd0
      have hb2 : (2 : ℕ) ∣ b := Nat.dvd_trans he hdvd
      obtain ⟨ k, rfl ⟩ := hob
      omega
    unfold Nat.ModEq
    show d % 2 = (1 : ℕ) % 2
    rw [hd1, Nat.mod_eq_of_lt (by omega : 1 < 2)]
  have hcard : (b.divisors).sum (fun _ => (1 : ℕ)) ≡ b.divisors.card [MOD 2] := by
    rw [hsum]
    exact Nat.ModEq.refl _
  exact Nat.ModEq.trans hcongr hcard

/-- An odd number with an odd divisor sum has an odd NUMBER of divisors. -/
theorem sigma_odd_imp_card_odd {b : ℕ} (hob : Odd b) (hs : Odd ((b.divisors).sum id)) :
    Odd b.divisors.card := by
  have h := sum_id_mod2 hob
  unfold Nat.ModEq at h
  have hb1 := Nat.odd_iff.mp hs
  have hc : b.divisors.card % 2 = 1 := by omega
  exact Nat.odd_iff.mpr hc

/-- The bridge from the leaf's own shape of deficiency to divisor parity: proper divisors summing to
`b - 1` give the odd divisor sum `2 * b - 1`. -/
theorem deficient_one_sigma_odd {b : ℕ} (hob : Odd b) (hb : 1 < b)
    (h : (b.properDivisors).sum id = b - 1) : Odd ((b.divisors).sum id) := by
  have h1 : (b.divisors).sum id = (b.properDivisors).sum id + b :=
    Nat.sum_divisors_eq_sum_properDivisors_add_self
  rw [h1, h]
  have hb1 : b % 2 = 1 := Nat.odd_iff.mp hob
  refine Nat.odd_iff.mpr ?_
  omega

/-- The last layer of the `hb2` bridge, named for the round that writes it:
`Odd b.divisors.card → ∃ r : ℕ, b = r * r`, for `b != 0`, by the involution `Prod.swap` on
`Nat.divisorsAntidiagonal` (fixed points `(r, r)`). Pin facts for that round, all measured on the pinned
tree today: `Nat.mem_divisorsAntidiagonal {x} : x \in divisorsAntidiagonal n <-> x.fst * x.snd = n \and
n != 0` (the nonzero conjunct is part of the statement, so `b != 0` is needed), `Nat.divisorsAntidiagonal`
is defined by `Icc 1 n`.filterMap, `Nat.card_divisors` and `card_divisors_mul` exist, and
`isSquare_iff_exists_mul_self` / `IsSquare.exists_mul_self` are the two forms of the goal. Composing that
with `deficient_one_sigma_odd` and `sigma_odd_imp_card_odd` is the `hb2` refutation of deficiency one in
the `b.factorization 3 = 2` branch. -/
theorem card_odd_imp_square_note : True := trivial

end LaneParity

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

namespace LaneHb3

open Finset Nat

/-- Thirteen cases: 8 is not a square mod 13 (the residue table). -/
theorem sq_not_eight : ∀ y : ZMod 13, y * y ≠ 8 := by decide

/-- 13 divides the divisor sum of `9 * m` as soon as 3 does not divide `m`: the divisor sum is
multiplicative, and the divisor sum of 9 is 13. -/
theorem thirteen_dvd_sum {m : ℕ} (hm : ¬ 3 ∣ m) : 13 ∣ ((9 * m).divisors).sum id := by
  have hcop3 : Nat.Coprime 3 m := (Nat.Prime.coprime_iff_not_dvd Nat.prime_three).mpr hm
  have hcop : Nat.Coprime 9 m := by simpa using Nat.Coprime.pow_left 2 hcop3
  rw [Nat.sum_divisors_mul hcop]
  have h9 : ((9 : ℕ).divisors).sum id = 13 := by decide
  rw [h9]
  exact dvd_mul_right 13 _

/-- `b - sum (b.properDivisors) = 2 * b - sum (b.divisors)`, in the integers. -/
theorem deficiency_eq {b : ℕ} :
    (b : ℤ) - ((b.properDivisors).sum id : ℤ) =
      2 * (b : ℤ) - ((b.divisors).sum id : ℤ) := by
  rw [Nat.sum_divisors_eq_sum_properDivisors_add_self]
  ring

/-- **The mod-13 refutation of deficiency one in the `3` squared branch.** With `b = 9 * m`, `m = r * r`
and `3` not dividing `m`, the proper divisors of `b` cannot sum to `b - 1`: deficiency one reads
`sigma_1 b = 2 * b - 1 = 18 * r^2 - 1`, 13 divides the left side, and 8 is not a square mod 13. -/
theorem branch_three_sq_false {b m r : ℕ} (hb : 1 < b) (hb9 : b = 9 * m) (hr : m = r * r)
    (h3m : ¬ 3 ∣ m) (heq : (b.properDivisors).sum id = b - 1) : False := by
  have hr1 : 1 ≤ r := by
    rcases Nat.eq_zero_or_pos r with hz | hp
    · exact absurd hb (by omega [hz, hr, hb9])
    · exact hp
  have hp1 : 1 ≤ 18 * (r * r) := by nlinarith
  have hsig : (b.divisors).sum id = 2 * b - 1 := by
    have hsum : (b.divisors).sum id = (b.properDivisors).sum id + b :=
      Nat.sum_divisors_eq_sum_properDivisors_add_self
    rw [heq] at hsum
    omega
  have h13 : 13 ∣ 18 * (r * r) - 1 := by
    have h13b : 13 ∣ (b.divisors).sum id := by
      rw [hb9]
      exact thirteen_dvd_sum h3m
    rw [hsig] at h13b
    have hb9' : 2 * b - 1 = 18 * (r * r) - 1 := by
      rw [hb9, hr]
      omega
    rw [hb9'] at h13b
    exact h13b
  haveI : Fact (Nat.Prime 13) := ⟨ by decide ⟩
  obtain ⟨ t, ht ⟩ := h13
  have hcast : ((18 * (r * r) : ℕ) : ZMod 13) - 1 = 0 := by
    have h := congrArg (fun x : ℕ => (x : ZMod 13)) ht
    rw [Nat.cast_sub hp1] at h
    rw [show ((13 * t : ℕ) : ZMod 13) = 0 from by rw [Nat.cast_mul]; simp] at h
    exact h
  have hmul : (18 : ZMod 13) * ((r : ZMod 13) * (r : ZMod 13)) = 1 := by
    have h2 : ((18 * (r * r) : ℕ) : ZMod 13) = 1 := by
      have h3 := congrArg (fun x : ZMod 13 => x + 1) hcast
      simpa using h3
    rw [Nat.cast_mul, Nat.cast_mul] at h2
    exact h2
  have hfive : (18 : ZMod 13) = (5 : ZMod 13) := by decide
  rw [hfive] at hmul
  have hfinal : ((r : ZMod 13) * (r : ZMod 13)) = 8 := by
    calc ((r : ZMod 13) * (r : ZMod 13))
        _ = 1 * ((r : ZMod 13) * (r : ZMod 13)) := by ring
      _ = (8 * 5) * ((r : ZMod 13) * (r : ZMod 13)) := by norm_num
      _ = 8 * (5 * ((r : ZMod 13) * (r : ZMod 13))) := by ring
      _ = 8 * 1 := by rw [hmul]
      _ = 8 := by ring
  exact sq_not_eight (r : ZMod 13) hfinal

/-- **The `hb2` obligation in the `3` squared branch.** A number of the shape `b = 9 * m` with `m` a
square and `3` not dividing `m` is not almost perfect: its deficiency is at least two. -/
theorem hb2_branch_three {b m r : ℕ} (hb : 1 < b) (hb9 : b = 9 * m) (hr : m = r * r)
    (h3m : ¬ 3 ∣ m) (hdef : (b.divisors).sum id < 2 * b) :
    2 ≤ (b : ℤ) - ((b.properDivisors).sum id : ℤ) := by
  have hge : 1 ≤ (b : ℤ) - ((b.properDivisors).sum id : ℤ) := by
    rw [deficiency_eq]
    have hd := hdef
    omega
  by_contra hlt
  have hx : ((b.properDivisors).sum id : ℤ) = (b : ℤ) - 1 := by
    have hd := deficiency_eq (b := b)
    omega
  have heq : (b.properDivisors).sum id = b - 1 := by
    rw [← Nat.cast_sub (show 1 ≤ b by omega)] at hx
    exact Nat.cast_inj.mp hx
  exact branch_three_sq_false hb hb9 hr h3m heq

end LaneHb3
