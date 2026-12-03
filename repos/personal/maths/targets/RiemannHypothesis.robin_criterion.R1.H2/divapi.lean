-- c21-42 (codex-21): the elementary divisor machinery under the Gronwall limsup, banked for the
-- Robin converse step `RiemannHypothesis.robin_criterion.R1.H2` (tier 2, 14 pts). Robin's converse --
-- sigma(n) < exp(gamma) * n * log(log n) for every n > 5040 forces the Riemann Hypothesis -- runs
-- through `limsup (fun n => sigma 1 n / (n * log (log n))) = exp eulerMascheroniConstant` (Gronwall
-- 1913), which Mathlib lacks at this pin. Both halves of Gronwall open with the identity proved
-- below: sigma(n)/n is the divisor sum of reciprocals, so it is controlled by the Euler product over
-- the primes dividing n, after which the prime-reciprocal asymptotics
-- (`Mathlib/NumberTheory/SumPrimeReciprocals`) do the rest. Import Mathlib only: probe cycles cost
-- seconds and nothing here depends on the reduction tree.
import Mathlib

namespace LaneRobin

open BigOperators Finset Nat

/-- Pointwise form of the reciprocal-divisor identity: `1/d = (n/d)/n` for a divisor `d` of `n`. -/
private theorem recip_eq_div (n d : ℕ) (hn : 0 < n) (hd : 0 < d) (hdvd : d∣n) :
    ((n / d : ℕ) : ℝ) / n = (d : ℝ) ⁻¹ := by
  have hn' : (n : ℝ) ≠ 0 := mod_cast hn.ne'
  have hd' : (d : ℝ) ≠ 0 := mod_cast hd.ne'
  have hprod : ((n / d : ℕ) : ℝ) * (d : ℝ) = (n : ℝ) :=
    mod_cast Nat.div_mul_cancel hdvd
  rw [div_eq_iff hn', mul_comm _ (n : ℝ), <- hprod, mul_assoc]
  field_simp

/-- **The divisor flip is a bijection.** For `1 <= n`, `d |-> n / d` maps `n.divisors` onto itself. -/
theorem image_div_divisors (n : ℕ) (hn : 1 <= n) :
    (n.divisors.image (fun d => n / d)) = n.divisors := by
  ext d
  simp only [mem_image, Nat.mem_divisors]
  constructor
  rintro ⟨ e, ⟨ hed, _ ⟩, rfl ⟩
  exact ⟨ Nat.div_dvd_of_dvd hed, by omega ⟩
  rintro ⟨ hdvd, _ ⟩
  have hpos : 0 < n / d :=
    Nat.div_pos (Nat.le_of_dvd (by omega) hdvd) (Nat.pos_of_dvd_of_pos hdvd (by omega))
  have heq : n / (n / d) = d :=
    Nat.div_eq_of_eq_mul_left hpos (Nat.mul_div_cancel' hdvd).symm
  exact ⟨n / d, ⟨⟨Nat.div_dvd_of_dvd hdvd, by omega⟩, heq⟩⟩

/-- **The flip is injective on the divisors of `n`.** -/
theorem injOn_div_divisors (n : ℕ) :
    Set.InjOn (fun d : ℕ => n / d) (↑n.divisors : Set ℕ) := by
  intro d1 hd1 d2 hd2 h
  obtain ⟨ h1d, hn0 ⟩ := Nat.mem_divisors.mp hd1
  obtain ⟨ h2d, _ ⟩ := Nat.mem_divisors.mp hd2
  have hn : 0 < n := Nat.pos_of_ne_zero hn0
  have hd1 : 0 < d1 := Nat.pos_of_dvd_of_pos h1d hn
  have hpos : 0 < n / d1 := Nat.div_pos (Nat.le_of_dvd hn h1d) hd1
  have h' : n / d1 = n / d2 := h
  have e1 : (n / d1) * d1 = n := Nat.div_mul_cancel h1d
  have e2 : (n / d2) * d2 = n := Nat.div_mul_cancel h2d
  rw [<- h'] at e2
  exact Nat.eq_of_mul_eq_mul_left hpos (e1.trans e2.symm)

/-- **sigma(n)/n is the divisor sum of reciprocals.** Stated over the raw divisor sum so it composes
with `ArithmeticFunction.sigma_apply_eq_sum` in a filing file. -/
theorem sum_recip_divisors_eq (n : ℕ) (hn : 1 <= n) :
    n.divisors.sum (fun d => (d : ℝ) ⁻¹) = n.divisors.sum (fun d => (d : ℝ)) / n := by
  have hn0 : 0 < n := by omega
  have hcast : n.divisors.sum (fun d => (d : ℝ) ⁻¹)
      = n.divisors.sum (fun d => ((n / d : ℕ) : ℝ) / n) := by
    apply Finset.sum_congr rfl
    intro d hd
    obtain ⟨ hdvd, hdn0 ⟩ := Nat.mem_divisors.mp hd
    exact (recip_eq_div n d hn0 (Nat.pos_of_dvd_of_pos hdvd hn0) hdvd).symm
  have hflip : n.divisors.sum (fun d => ((n / d : ℕ) : ℝ))
      = (n.divisors.image (fun d => n / d)).sum (fun x : ℕ => (x : ℝ)) :=
    ((Finset.sum_image (f := fun x : ℕ => (x : ℝ)) (g := fun d : ℕ => n / d)
      (injOn_div_divisors n))).symm
  rw [hcast, <- sum_div, hflip, image_div_divisors n hn]

end LaneRobin
