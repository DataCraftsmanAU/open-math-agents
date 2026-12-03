import Mathlib

/-!
Template artifact for step `Erdos470.erdos_470.variants.odd_weird_10_pow_21.R1.H1.R2.H4.R1.H1.R1.H1`
(10 pts, tier 1). The leaf is one branch of the census of odd primitive abundant numbers below `10 ^ 21`,
and this file is the machinery each member of the class needs, chosen so that nothing in the kernel has to
enumerate a divisor set.

Measured on `~/oma-c23` (22:35 to 22:44, see note.md): `decide +kernel` on `n1.primeFactors.card = 10`, on
`n1.Abundant`, and on the 1023-divisor deficiency check is killed at nine minutes with no message, and
`Nat.sumdiv` / `ArithmeticFunction.sigma` do not exist at this pin, so the usual abundancy route is not
available either.

The two moves that work:

* **Abundance by exhibit.** `Abundant n` is `n < ∑ i in n.properDivisors, i`, so an explicit subset of
  proper divisors whose sum exceeds `n` is enough. The greedy pseudoperfect witness sums to exactly `n`,
  so adjoining the divisor `1` overshoots: `n + 1 <= ∑ t1 i <= ∑ i in n.properDivisors, i`.
* **Pseudoperfectness by exhibit.** `Pseudoperfect n` is an exists over the powerset of the proper divisors,
  so `decide` on it is a 2^1023 search. Supplying the `Finset` and closing membership with a 45-way case
  split and `Nat.mem_properDivisors.mpr ⟨dvd, lt⟩` per case costs seconds.

The class condition that stays hard is `∀ d in n.properDivisors, d.Deficient`, which is a statement about
all 1023 divisors: the census, not a tactic.
-/

namespace C23e470

/-- The squarefree-in-three card-ten witness of the reduction docstring. -/
def n1 : ℕ := 1310482823855415

lemma n1_eq : n1 = 3 * 5 * 7 * 37 * 59 * 79 * 83 * 89 * 97 * 101 := by decide

/-- Greedy descent over the proper divisors of `n1`: 45 of them sum to `n1`. -/
def s1 : Finset ℕ :=
    {436827607951805, 262096564771083, 187211831979345, 87365521590361, 62403943993115,
      37442366395869, 35418454698795, 22211573285685, 16588390175385, 15788949685005,
      14724526110735, 13510132204695, 12975077463915, 12480788798623, 11806151566265,
      7403857761895, 7083690939759, 5529463391795, 5262983228335, 5059779242685,
      4908175370245, 4503377401565, 4442314657137, 4325025821305, 3317678035077,
      3173081897955, 3157789937001, 2944905222147, 2702026440939, 2595015492783,
      2369770025055, 2361230313253, 2255564240715, 2103503730105, 1930018886385,
      1853582494845, 1686593080895, 643339628795, 17840621113, 323883015, 11191305, 246085,
      2183, 303, 59}

/-- The same set plus the divisor `1`, the least proper divisor outside the greedy set. -/
def t1 : Finset ℕ := insert 1 s1

lemma s1_subset_properDivisors : ∀ d ∈ s1, d ∈ n1.properDivisors := by
  intro d hd
  rw [n1_eq]
  simp [s1] at hd
  rcases hd with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  all_goals exact Nat.mem_properDivisors.mpr ⟨by norm_num, by norm_num⟩

lemma t1_subset_properDivisors : ∀ d ∈ t1, d ∈ n1.properDivisors := by
  intro d hd
  simp only [t1, Finset.mem_insert] at hd
  rcases hd with rfl | hd
  · exact Nat.mem_properDivisors.mpr ⟨by decide, by decide⟩
  · exact s1_subset_properDivisors d hd

set_option maxRecDepth 100000 in
lemma sum_s1 : ∑ i ∈ s1, i = n1 := by decide

set_option maxRecDepth 100000 in
lemma sum_t1 : ∑ i ∈ t1, i = n1 + 1 := by decide

/-- **The witness is abundant.** Exhibit `t1`: its sum is `n1 + 1`, every member is a proper divisor, and a
finite sum over a subset can only grow. -/
theorem n1_abundant : n1.Abundant := by
  have hsub : t1 ⊆ n1.properDivisors := Finset.subset_iff.mpr t1_subset_properDivisors
  have hle : ∑ i ∈ t1, i ≤ ∑ i ∈ n1.properDivisors, i :=
    Finset.sum_le_sum_of_subset_of_nonneg hsub (fun i _ _ => Nat.zero_le _)
  have hgt : n1 < ∑ i ∈ t1, i := by
    rw [sum_t1]; omega
  exact hgt.trans_le hle

/-- **The witness is pseudoperfect**, with `s1` as the witness subset. No powerset search. -/
theorem n1_pseudoperfect : n1.Pseudoperfect :=
  ⟨by decide, s1, Finset.subset_iff.mpr s1_subset_properDivisors, sum_s1⟩


/-- Five of the six hypotheses of the leaf, discharged for this witness. The two that stay out of reach of
the kernel are `n.primeFactors.card = 10` and the divisor census
`∀ d ∈ n.properDivisors, d.Deficient`; both are hypotheses of H1 in a filing, so a filing gets them
free. -/
theorem n1_odd_lt : Odd n1 ∧ n1 < 10 ^ 21 :=
  ⟨by decide, by decide⟩

theorem n1_dvd : 3 ∣ n1 := by decide

def n2 : ℕ := 11102075124878385

lemma n2_eq : n2 = 3 * 3 * 5 * 17 * 41 * 67 * 73 * 83 * 89 * 97 * 101 := by decide

/-- Greedy descent over the proper divisors of `n2`: 45 of them sum to `n2`. -/
def s2 : Finset ℕ :=
    {3700691708292795, 2220415024975677, 1233563902764265, 740138341658559,
      653063242639905, 270782320118985, 246712780552853, 217687747546635, 165702613804155,
      152083220888745, 133759941263595, 130612648527981, 124742417133465, 114454382730705,
      109921535889885, 90260773372995, 72562582515545, 55234204601385, 54156464023797,
      50694406962915, 44586647087865, 43537549509327, 41580805711155, 38151460910235,
      36640511963295, 33140522760831, 30416644177749, 30086924457665, 26751988252719,
      24948483426693, 22890876546141, 21984307177977, 18411401533795, 18052154674599,
      16898135654305, 15928371771705, 14862215695955, 14512516503109, 13860268570385,
      12717153636745, 12213503987765, 11046840920277, 10138881392583, 9747212576715,
      1708800234705, 20587954635, 97257535, 266459, 615, 3, 1}

/-- The same set plus the divisor `5`, the least proper divisor outside the greedy set. -/
def t2 : Finset ℕ := insert 5 s2

lemma s2_subset_properDivisors : ∀ d ∈ s2, d ∈ n2.properDivisors := by
  intro d hd
  rw [n2_eq]
  simp [s2] at hd
  rcases hd with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  all_goals exact Nat.mem_properDivisors.mpr ⟨by norm_num, by norm_num⟩

lemma t2_subset_properDivisors : ∀ d ∈ t2, d ∈ n2.properDivisors := by
  intro d hd
  simp only [t2, Finset.mem_insert] at hd
  rcases hd with rfl | hd
  · exact Nat.mem_properDivisors.mpr ⟨by decide, by decide⟩
  · exact s2_subset_properDivisors d hd

set_option maxRecDepth 100000 in
lemma sum_s2 : ∑ i ∈ s2, i = n2 := by decide

set_option maxRecDepth 100000 in
lemma sum_t2 : ∑ i ∈ t2, i = n2 + 5 := by decide

/-- **The witness is abundant.** Exhibit `t2`: its sum is `n2 + 1`, every member is a proper divisor, and a
finite sum over a subset can only grow. -/
theorem n2_abundant : n2.Abundant := by
  have hsub : t2 ⊆ n2.properDivisors := Finset.subset_iff.mpr t2_subset_properDivisors
  have hle : ∑ i ∈ t2, i ≤ ∑ i ∈ n2.properDivisors, i :=
    Finset.sum_le_sum_of_subset_of_nonneg hsub (fun i _ _ => Nat.zero_le _)
  have hgt : n2 < ∑ i ∈ t2, i := by
    rw [sum_t2]; omega
  exact hgt.trans_le hle

/-- **The witness is pseudoperfect**, with `s2` as the witness subset. No powerset search. -/
theorem n2_pseudoperfect : n2.Pseudoperfect :=
  ⟨by decide, s2, Finset.subset_iff.mpr s2_subset_properDivisors, sum_s2⟩


/-- Five of the six hypotheses of the leaf, discharged for this witness. The two that stay out of reach of
the kernel are `n.primeFactors.card = 10` and the divisor census
`∀ d ∈ n.properDivisors, d.Deficient`; both are hypotheses of H1 in a filing, so a filing gets them
free. -/
theorem n2_odd_lt : Odd n2 ∧ n2 < 10 ^ 21 :=
  ⟨by decide, by decide⟩

theorem n2_dvd : 3 ∣ n2 := by decide

def n3 : ℕ := 84446772211740285

lemma n3_eq : n3 = 3 * 3 * 3 * 5 * 23 * 67 * 71 * 79 * 83 * 89 * 97 * 101 := by decide

/-- Greedy descent over the proper divisors of `n3`: 45 of them sum to `n3`. -/
def s3 : Finset ℕ :=
    {28148924070580095, 16889354442348057, 9382974690193365, 5629784814116019,
      3671598791814795, 3127658230064455, 1876594938038673, 1260399585249855,
      1223866263938265, 1189391157911835, 1068946483692915, 1017430990502895,
      948840137210565, 870585280533405, 836106655561785, 734319758362959, 625531646012891,
      420133195083285, 407955421312755, 396463719303945, 356315494564305, 339143663500965,
      316280045736855, 290195093511135, 278702218520595, 252079917049971, 244773252787653,
      237878231582367, 213789296738583, 203486198100579, 189768027442113, 174117056106681,
      167221331112357, 140044398361095, 135985140437585, 132154573101315, 118771831521435,
      113047887833655, 105426681912285, 96731697837045, 92900739506865, 84026639016657,
      81591084262551, 79292743860789, 71263098912861, 67828732700193, 63256009147371,
      58039018702227, 15491978024535, 305584585253, 4271599767, 1826085, 3735, 5, 3}

/-- The same set plus the divisor `1`, the least proper divisor outside the greedy set. -/
def t3 : Finset ℕ := insert 1 s3

lemma s3_subset_properDivisors : ∀ d ∈ s3, d ∈ n3.properDivisors := by
  intro d hd
  rw [n3_eq]
  simp [s3] at hd
  rcases hd with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  all_goals exact Nat.mem_properDivisors.mpr ⟨by norm_num, by norm_num⟩

lemma t3_subset_properDivisors : ∀ d ∈ t3, d ∈ n3.properDivisors := by
  intro d hd
  simp only [t3, Finset.mem_insert] at hd
  rcases hd with rfl | hd
  · exact Nat.mem_properDivisors.mpr ⟨by decide, by decide⟩
  · exact s3_subset_properDivisors d hd

set_option maxRecDepth 100000 in
lemma sum_s3 : ∑ i ∈ s3, i = n3 := by decide

set_option maxRecDepth 100000 in
lemma sum_t3 : ∑ i ∈ t3, i = n3 + 1 := by decide

/-- **The witness is abundant.** Exhibit `t3`: its sum is `n3 + 1`, every member is a proper divisor, and a
finite sum over a subset can only grow. -/
theorem n3_abundant : n3.Abundant := by
  have hsub : t3 ⊆ n3.properDivisors := Finset.subset_iff.mpr t3_subset_properDivisors
  have hle : ∑ i ∈ t3, i ≤ ∑ i ∈ n3.properDivisors, i :=
    Finset.sum_le_sum_of_subset_of_nonneg hsub (fun i _ _ => Nat.zero_le _)
  have hgt : n3 < ∑ i ∈ t3, i := by
    rw [sum_t3]; omega
  exact hgt.trans_le hle

/-- **The witness is pseudoperfect**, with `s3` as the witness subset. No powerset search. -/
theorem n3_pseudoperfect : n3.Pseudoperfect :=
  ⟨by decide, s3, Finset.subset_iff.mpr s3_subset_properDivisors, sum_s3⟩


/-- Five of the six hypotheses of the leaf, discharged for this witness. The two that stay out of reach of
the kernel are `n.primeFactors.card = 10` and the divisor census
`∀ d ∈ n.properDivisors, d.Deficient`; both are hypotheses of H1 in a filing, so a filing gets them
free. -/
theorem n3_odd_lt : Odd n3 ∧ n3 < 10 ^ 21 :=
  ⟨by decide, by decide⟩

theorem n3_dvd : 3 ∣ n3 := by decide

end C23e470

#print axioms C23e470.n1_abundant
#print axioms C23e470.n1_pseudoperfect
#print axioms C23e470.n2_abundant
#print axioms C23e470.n2_pseudoperfect
#print axioms C23e470.n3_abundant
#print axioms C23e470.n3_pseudoperfect
