import Mathlib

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
