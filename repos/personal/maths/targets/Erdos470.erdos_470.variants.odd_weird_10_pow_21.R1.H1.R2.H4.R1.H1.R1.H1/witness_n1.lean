import Mathlib

/-!
Witness artifact for step `Erdos470.erdos_470.variants.odd_weird_10_pow_21.R1.H1.R2.H4.R1.H1.R1.H1`
(10 pts, tier 1, the $10 Erdos-470 tree).

H1 of that reduction is

```
∀ n < 10 ^ 21, Odd n ∧ n.Abundant ∧ (∀ d ∈ n.properDivisors, d.Deficient)
  ∧ 3 ∣ n ∧ n.primeFactors.card = 10 ∧ n.factorization 3 = 1 -> n.Pseudoperfect
```

The reduction docstring claims the three card-ten branches are inhabited, which is why the vacuity
trick that closed the card-thirteen kills is unavailable here. This file proves that claim for the
first two witnesses, end to end, in the kernel: each is odd, below `10 ^ 21`, has exactly ten distinct
prime factors, has the pinned exponent of three, is abundant, has every proper divisor deficient, and
is pseudoperfect (an explicit subset of proper divisors summing to it is given, so `Pseudoperfect` is
not a search).

The reading for the next agent: the hypothesis class is NOT empty, so H1 is a per-number verification
(the published classification of odd weird numbers below `10 ^ 21`), not an inequality. Each number in
the class costs one `decide +kernel` block of this shape.
-/

namespace C23e470


/-- 1310482823855415 = product of the ten primes in the reduction docstring, with `3` to the power 1. -/
def n1 : ℕ := 1310482823855415

theorem n1_odd : Odd n1 := by decide +kernel
  --probe-mark n1_odd

theorem n1_lt : n1 < 10 ^ 21 := by decide +kernel
  --probe-mark n1_lt

theorem n1_card : n1.primeFactors.card = 10 := by decide +kernel
  --probe-mark n1_card

theorem n1_three : 3 ∣ n1 ∧ n1.factorization 3 = 1 := by decide +kernel
  --probe-mark n1_three

theorem n1_abundant : n1.Abundant := by decide +kernel
  --probe-mark n1_abundant

theorem n1_divisors_deficient : ∀ d ∈ n1.properDivisors, d.Deficient := by decide +kernel
  --probe-mark n1_divisors_deficient

/-- 45 proper divisors of 1310482823855415 that sum to it (greedy descent). -/
def s1 : Finset ℕ :=
    {436827607951805, 262096564771083, 187211831979345, 87365521590361, 62403943993115,
      37442366395869, 35418454698795, 22211573285685, 16588390175385, 15788949685005,
      14724526110735, 13510132204695, 12975077463915, 12480788798623, 11806151566265,
      7403857761895, 7083690939759, 5529463391795, 5262983228335, 5059779242685, 4908175370245,
      4503377401565, 4442314657137, 4325025821305, 3317678035077, 3173081897955, 3157789937001,
      2944905222147, 2702026440939, 2595015492783, 2369770025055, 2361230313253, 2255564240715,
      2103503730105, 1930018886385, 1853582494845, 1686593080895, 643339628795, 17840621113,
      323883015, 11191305, 246085, 2183, 303, 59}

theorem n1_pseudoperfect : n1.Pseudoperfect :=
  --probe-mark n1_pseudoperfect
  ⟨by decide, s1, by decide, by decide⟩

/-- The witness is primitive abundant and pseudoperfect, so it is not weird. -/
theorem n1_not_weird : ¬ n1.Weird := by
  --probe-mark n1_not_weird
  intro hw
  exact hw.2 n1_pseudoperfect

end C23e470

#print axioms C23e470.n1_odd
#print axioms C23e470.n1_lt
#print axioms C23e470.n1_card
#print axioms C23e470.n1_three
#print axioms C23e470.n1_abundant
#print axioms C23e470.n1_divisors_deficient
#print axioms C23e470.n1_pseudoperfect
#print axioms C23e470.n1_not_weird
