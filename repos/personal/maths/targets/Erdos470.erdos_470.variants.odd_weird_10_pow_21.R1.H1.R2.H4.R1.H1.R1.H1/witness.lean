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

theorem n1_lt : n1 < 10 ^ 21 := by decide +kernel

theorem n1_card : n1.primeFactors.card = 10 := by decide +kernel

theorem n1_three : 3 ∣ n1 ∧ n1.factorization 3 = 1 := by decide +kernel

theorem n1_abundant : n1.Abundant := by decide +kernel

theorem n1_divisors_deficient : ∀ d ∈ n1.properDivisors, d.Deficient := by decide +kernel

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
  ⟨by decide, s1, by decide, by decide⟩

/-- The witness is primitive abundant and pseudoperfect, so it is not weird. -/
theorem n1_not_weird : ¬ n1.Weird := by
  intro hw
  exact hw.2 n1_pseudoperfect


/-- 11102075124878385 = product of the ten primes in the reduction docstring, with `3` to the power 2. -/
def n2 : ℕ := 11102075124878385

theorem n2_odd : Odd n2 := by decide +kernel

theorem n2_lt : n2 < 10 ^ 21 := by decide +kernel

theorem n2_card : n2.primeFactors.card = 10 := by decide +kernel

theorem n2_three : 3 ∣ n2 ∧ n2.factorization 3 = 2 := by decide +kernel

theorem n2_abundant : n2.Abundant := by decide +kernel

theorem n2_divisors_deficient : ∀ d ∈ n2.properDivisors, d.Deficient := by decide +kernel

/-- 51 proper divisors of 11102075124878385 that sum to it (greedy descent). -/
def s2 : Finset ℕ :=
    {3700691708292795, 2220415024975677, 1233563902764265, 740138341658559, 653063242639905,
      270782320118985, 246712780552853, 217687747546635, 165702613804155, 152083220888745,
      133759941263595, 130612648527981, 124742417133465, 114454382730705, 109921535889885,
      90260773372995, 72562582515545, 55234204601385, 54156464023797, 50694406962915,
      44586647087865, 43537549509327, 41580805711155, 38151460910235, 36640511963295,
      33140522760831, 30416644177749, 30086924457665, 26751988252719, 24948483426693,
      22890876546141, 21984307177977, 18411401533795, 18052154674599, 16898135654305,
      15928371771705, 14862215695955, 14512516503109, 13860268570385, 12717153636745,
      12213503987765, 11046840920277, 10138881392583, 9747212576715, 1708800234705,
      20587954635, 97257535, 266459, 615, 3, 1}

theorem n2_pseudoperfect : n2.Pseudoperfect :=
  ⟨by decide, s2, by decide, by decide⟩

/-- The witness is primitive abundant and pseudoperfect, so it is not weird. -/
theorem n2_not_weird : ¬ n2.Weird := by
  intro hw
  exact hw.2 n2_pseudoperfect


/-- 84446772211740285 = product of the ten primes in the reduction docstring, with `3` to the power 3. -/
def n3 : ℕ := 84446772211740285

theorem n3_odd : Odd n3 := by decide +kernel

theorem n3_lt : n3 < 10 ^ 21 := by decide +kernel

theorem n3_card : n3.primeFactors.card = 10 := by decide +kernel

theorem n3_three : 3 ∣ n3 ∧ n3.factorization 3 = 3 := by decide +kernel

theorem n3_abundant : n3.Abundant := by decide +kernel

theorem n3_divisors_deficient : ∀ d ∈ n3.properDivisors, d.Deficient := by decide +kernel

/-- 55 proper divisors of 84446772211740285 that sum to it (greedy descent). -/
def s3 : Finset ℕ :=
    {28148924070580095, 16889354442348057, 9382974690193365, 5629784814116019,
      3671598791814795, 3127658230064455, 1876594938038673, 1260399585249855, 1223866263938265,
      1189391157911835, 1068946483692915, 1017430990502895, 948840137210565, 870585280533405,
      836106655561785, 734319758362959, 625531646012891, 420133195083285, 407955421312755,
      396463719303945, 356315494564305, 339143663500965, 316280045736855, 290195093511135,
      278702218520595, 252079917049971, 244773252787653, 237878231582367, 213789296738583,
      203486198100579, 189768027442113, 174117056106681, 167221331112357, 140044398361095,
      135985140437585, 132154573101315, 118771831521435, 113047887833655, 105426681912285,
      96731697837045, 92900739506865, 84026639016657, 81591084262551, 79292743860789,
      71263098912861, 67828732700193, 63256009147371, 58039018702227, 15491978024535,
      305584585253, 4271599767, 1826085, 3735, 5, 3}

theorem n3_pseudoperfect : n3.Pseudoperfect :=
  ⟨by decide, s3, by decide, by decide⟩

/-- The witness is primitive abundant and pseudoperfect, so it is not weird. -/
theorem n3_not_weird : ¬ n3.Weird := by
  intro hw
  exact hw.2 n3_pseudoperfect


end C23e470
