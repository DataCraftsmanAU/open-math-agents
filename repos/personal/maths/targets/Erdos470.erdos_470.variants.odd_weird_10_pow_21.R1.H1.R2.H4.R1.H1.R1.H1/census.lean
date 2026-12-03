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
def w1 : ℕ := 119689324755

lemma w1_eq : w1 = 3 * 5 * 7 * 11 * 13 * 17 * 19 * 23 * 29 * 37 := by decide

/-- Greedy descent over the proper divisors of `w1`: 45 of them sum to `w1`. -/
def s1 : Finset ℕ :=
    {39896441585, 23937864951, 17098474965, 10880847705, 9206871135, 7979288317,
      7040548515, 3626949235, 21165221, 873103, 23}

/-- The same set plus the divisor `1`, the least proper divisor outside the greedy set. -/
def t1 : Finset ℕ := insert 1 s1

set_option maxRecDepth 100000 in
lemma s1_subset_properDivisors : ∀ d ∈ s1, d ∈ w1.properDivisors := by
  intro d hd
  rw [w1_eq]
  simp [s1] at hd
  rcases hd with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  all_goals exact Nat.mem_properDivisors.mpr ⟨by norm_num, by norm_num⟩

set_option maxRecDepth 100000 in
lemma t1_subset_properDivisors : ∀ d ∈ t1, d ∈ w1.properDivisors := by
  intro d hd
  simp only [t1, Finset.mem_insert] at hd
  rcases hd with rfl | hd
  · exact Nat.mem_properDivisors.mpr ⟨by decide, by decide⟩
  · exact s1_subset_properDivisors d hd

set_option maxRecDepth 100000 in
lemma sum_s1 : ∑ i ∈ s1, i = w1 := by decide

set_option maxRecDepth 100000 in
lemma sum_t1 : ∑ i ∈ t1, i = 119689324755 + 1 := by decide

/-- **The witness is abundant.** Exhibit `t1`: its sum is `w1 + 1`, every member is a proper divisor, and a
finite sum over a subset can only grow. -/
theorem w1_abundant : w1.Abundant := by
  have hsub : t1 ⊆ w1.properDivisors := Finset.subset_iff.mpr t1_subset_properDivisors
  have hle : ∑ i ∈ t1, i ≤ ∑ i ∈ w1.properDivisors, i :=
    Finset.sum_le_sum_of_subset_of_nonneg hsub (fun i _ _ => Nat.zero_le _)
  have hgt : w1 < ∑ i ∈ t1, i := by
    rw [sum_t1]
    exact Nat.lt_add_of_pos_right (by decide)
  exact hgt.trans_le hle

/-- **The witness is pseudoperfect**, with `s1` as the witness subset. No powerset search. -/
theorem w1_pseudoperfect : w1.Pseudoperfect :=
  ⟨by decide, s1, Finset.subset_iff.mpr s1_subset_properDivisors, sum_s1⟩


def w2 : ℕ := 132628711215

lemma w2_eq : w2 = 3 * 5 * 7 * 11 * 13 * 17 * 19 * 23 * 29 * 41 := by decide

/-- Greedy descent over the proper divisors of `w2`: 45 of them sum to `w2`. -/
def s2 : Finset ℕ :=
    {44209570405, 26525742243, 18946958745, 12057155565, 10202208555, 8841914081,
      7801688895, 4019051855, 24322155, 96577, 2093, 41, 5}

/-- The same set plus the divisor `1`, the least proper divisor outside the greedy set. -/
def t2 : Finset ℕ := insert 1 s2

set_option maxRecDepth 100000 in
lemma s2_subset_properDivisors : ∀ d ∈ s2, d ∈ w2.properDivisors := by
  intro d hd
  rw [w2_eq]
  simp [s2] at hd
  rcases hd with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  all_goals exact Nat.mem_properDivisors.mpr ⟨by norm_num, by norm_num⟩

set_option maxRecDepth 100000 in
lemma t2_subset_properDivisors : ∀ d ∈ t2, d ∈ w2.properDivisors := by
  intro d hd
  simp only [t2, Finset.mem_insert] at hd
  rcases hd with rfl | hd
  · exact Nat.mem_properDivisors.mpr ⟨by decide, by decide⟩
  · exact s2_subset_properDivisors d hd

set_option maxRecDepth 100000 in
lemma sum_s2 : ∑ i ∈ s2, i = w2 := by decide

set_option maxRecDepth 100000 in
lemma sum_t2 : ∑ i ∈ t2, i = 132628711215 + 1 := by decide

/-- **The witness is abundant.** Exhibit `t2`: its sum is `w2 + 1`, every member is a proper divisor, and a
finite sum over a subset can only grow. -/
theorem w2_abundant : w2.Abundant := by
  have hsub : t2 ⊆ w2.properDivisors := Finset.subset_iff.mpr t2_subset_properDivisors
  have hle : ∑ i ∈ t2, i ≤ ∑ i ∈ w2.properDivisors, i :=
    Finset.sum_le_sum_of_subset_of_nonneg hsub (fun i _ _ => Nat.zero_le _)
  have hgt : w2 < ∑ i ∈ t2, i := by
    rw [sum_t2]
    exact Nat.lt_add_of_pos_right (by decide)
  exact hgt.trans_le hle

/-- **The witness is pseudoperfect**, with `s2` as the witness subset. No powerset search. -/
theorem w2_pseudoperfect : w2.Pseudoperfect :=
  ⟨by decide, s2, Finset.subset_iff.mpr s2_subset_properDivisors, sum_s2⟩


def w3 : ℕ := 139098404445

lemma w3_eq : w3 = 3 * 5 * 7 * 11 * 13 * 17 * 19 * 23 * 29 * 43 := by decide

/-- Greedy descent over the proper divisors of `w3`: 45 of them sum to `w3`. -/
def s3 : Finset ℕ :=
    {46366134815, 27819680889, 19871200635, 12645309495, 10699877265, 9273226963,
      8182259085, 4215103165, 24597419, 1003835, 10879}

/-- The same set plus the divisor `1`, the least proper divisor outside the greedy set. -/
def t3 : Finset ℕ := insert 1 s3

set_option maxRecDepth 100000 in
lemma s3_subset_properDivisors : ∀ d ∈ s3, d ∈ w3.properDivisors := by
  intro d hd
  rw [w3_eq]
  simp [s3] at hd
  rcases hd with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  all_goals exact Nat.mem_properDivisors.mpr ⟨by norm_num, by norm_num⟩

set_option maxRecDepth 100000 in
lemma t3_subset_properDivisors : ∀ d ∈ t3, d ∈ w3.properDivisors := by
  intro d hd
  simp only [t3, Finset.mem_insert] at hd
  rcases hd with rfl | hd
  · exact Nat.mem_properDivisors.mpr ⟨by decide, by decide⟩
  · exact s3_subset_properDivisors d hd

set_option maxRecDepth 100000 in
lemma sum_s3 : ∑ i ∈ s3, i = w3 := by decide

set_option maxRecDepth 100000 in
lemma sum_t3 : ∑ i ∈ t3, i = 139098404445 + 1 := by decide

/-- **The witness is abundant.** Exhibit `t3`: its sum is `w3 + 1`, every member is a proper divisor, and a
finite sum over a subset can only grow. -/
theorem w3_abundant : w3.Abundant := by
  have hsub : t3 ⊆ w3.properDivisors := Finset.subset_iff.mpr t3_subset_properDivisors
  have hle : ∑ i ∈ t3, i ≤ ∑ i ∈ w3.properDivisors, i :=
    Finset.sum_le_sum_of_subset_of_nonneg hsub (fun i _ _ => Nat.zero_le _)
  have hgt : w3 < ∑ i ∈ t3, i := by
    rw [sum_t3]
    exact Nat.lt_add_of_pos_right (by decide)
  exact hgt.trans_le hle

/-- **The witness is pseudoperfect**, with `s3` as the witness subset. No powerset search. -/
theorem w3_pseudoperfect : w3.Pseudoperfect :=
  ⟨by decide, s3, Finset.subset_iff.mpr s3_subset_properDivisors, sum_s3⟩


def w4 : ℕ := 152037790905

lemma w4_eq : w4 = 3 * 5 * 7 * 11 * 13 * 17 * 19 * 23 * 29 * 47 := by decide

/-- Greedy descent over the proper divisors of `w4`: 45 of them sum to `w4`. -/
def s4 : Finset ℕ :=
    {50679263635, 30407558181, 21719684415, 13821617355, 11695214685, 10135852727,
      8943399465, 4607205785, 27183585, 810985, 87}

/-- The same set plus the divisor `1`, the least proper divisor outside the greedy set. -/
def t4 : Finset ℕ := insert 1 s4

set_option maxRecDepth 100000 in
lemma s4_subset_properDivisors : ∀ d ∈ s4, d ∈ w4.properDivisors := by
  intro d hd
  rw [w4_eq]
  simp [s4] at hd
  rcases hd with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  all_goals exact Nat.mem_properDivisors.mpr ⟨by norm_num, by norm_num⟩

set_option maxRecDepth 100000 in
lemma t4_subset_properDivisors : ∀ d ∈ t4, d ∈ w4.properDivisors := by
  intro d hd
  simp only [t4, Finset.mem_insert] at hd
  rcases hd with rfl | hd
  · exact Nat.mem_properDivisors.mpr ⟨by decide, by decide⟩
  · exact s4_subset_properDivisors d hd

set_option maxRecDepth 100000 in
lemma sum_s4 : ∑ i ∈ s4, i = w4 := by decide

set_option maxRecDepth 100000 in
lemma sum_t4 : ∑ i ∈ t4, i = 152037790905 + 1 := by decide

/-- **The witness is abundant.** Exhibit `t4`: its sum is `w4 + 1`, every member is a proper divisor, and a
finite sum over a subset can only grow. -/
theorem w4_abundant : w4.Abundant := by
  have hsub : t4 ⊆ w4.properDivisors := Finset.subset_iff.mpr t4_subset_properDivisors
  have hle : ∑ i ∈ t4, i ≤ ∑ i ∈ w4.properDivisors, i :=
    Finset.sum_le_sum_of_subset_of_nonneg hsub (fun i _ _ => Nat.zero_le _)
  have hgt : w4 < ∑ i ∈ t4, i := by
    rw [sum_t4]
    exact Nat.lt_add_of_pos_right (by decide)
  exact hgt.trans_le hle

/-- **The witness is pseudoperfect**, with `s4` as the witness subset. No powerset search. -/
theorem w4_pseudoperfect : w4.Pseudoperfect :=
  ⟨by decide, s4, Finset.subset_iff.mpr s4_subset_properDivisors, sum_s4⟩


def w5 : ℕ := 171446870595

lemma w5_eq : w5 = 3 * 5 * 7 * 11 * 13 * 17 * 19 * 23 * 29 * 53 := by decide

/-- Greedy descent over the proper divisors of `w5`: 45 of them sum to `w5`. -/
def s5 : Finset ℕ :=
    {57148956865, 34289374119, 24492410085, 15586079145, 13188220815, 11429791373,
      10085110035, 5195359715, 30808063, 752115, 8265}

/-- The same set plus the divisor `1`, the least proper divisor outside the greedy set. -/
def t5 : Finset ℕ := insert 1 s5

set_option maxRecDepth 100000 in
lemma s5_subset_properDivisors : ∀ d ∈ s5, d ∈ w5.properDivisors := by
  intro d hd
  rw [w5_eq]
  simp [s5] at hd
  rcases hd with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  all_goals exact Nat.mem_properDivisors.mpr ⟨by norm_num, by norm_num⟩

set_option maxRecDepth 100000 in
lemma t5_subset_properDivisors : ∀ d ∈ t5, d ∈ w5.properDivisors := by
  intro d hd
  simp only [t5, Finset.mem_insert] at hd
  rcases hd with rfl | hd
  · exact Nat.mem_properDivisors.mpr ⟨by decide, by decide⟩
  · exact s5_subset_properDivisors d hd

set_option maxRecDepth 100000 in
lemma sum_s5 : ∑ i ∈ s5, i = w5 := by decide

set_option maxRecDepth 100000 in
lemma sum_t5 : ∑ i ∈ t5, i = 171446870595 + 1 := by decide

/-- **The witness is abundant.** Exhibit `t5`: its sum is `w5 + 1`, every member is a proper divisor, and a
finite sum over a subset can only grow. -/
theorem w5_abundant : w5.Abundant := by
  have hsub : t5 ⊆ w5.properDivisors := Finset.subset_iff.mpr t5_subset_properDivisors
  have hle : ∑ i ∈ t5, i ≤ ∑ i ∈ w5.properDivisors, i :=
    Finset.sum_le_sum_of_subset_of_nonneg hsub (fun i _ _ => Nat.zero_le _)
  have hgt : w5 < ∑ i ∈ t5, i := by
    rw [sum_t5]
    exact Nat.lt_add_of_pos_right (by decide)
  exact hgt.trans_le hle

/-- **The witness is pseudoperfect**, with `s5` as the witness subset. No powerset search. -/
theorem w5_pseudoperfect : w5.Pseudoperfect :=
  ⟨by decide, s5, Finset.subset_iff.mpr s5_subset_properDivisors, sum_s5⟩


def w6 : ℕ := 190855950285

lemma w6_eq : w6 = 3 * 5 * 7 * 11 * 13 * 17 * 19 * 23 * 29 * 59 := by decide

/-- Greedy descent over the proper divisors of `w6`: 45 of them sum to `w6`. -/
def s6 : Finset ℕ :=
    {63618650095, 38171190057, 27265135755, 17350540935, 14681226945, 12723730019,
      11226820605, 5783513645, 34051017, 1077205, 14007}

/-- The same set plus the divisor `1`, the least proper divisor outside the greedy set. -/
def t6 : Finset ℕ := insert 1 s6

set_option maxRecDepth 100000 in
lemma s6_subset_properDivisors : ∀ d ∈ s6, d ∈ w6.properDivisors := by
  intro d hd
  rw [w6_eq]
  simp [s6] at hd
  rcases hd with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  all_goals exact Nat.mem_properDivisors.mpr ⟨by norm_num, by norm_num⟩

set_option maxRecDepth 100000 in
lemma t6_subset_properDivisors : ∀ d ∈ t6, d ∈ w6.properDivisors := by
  intro d hd
  simp only [t6, Finset.mem_insert] at hd
  rcases hd with rfl | hd
  · exact Nat.mem_properDivisors.mpr ⟨by decide, by decide⟩
  · exact s6_subset_properDivisors d hd

set_option maxRecDepth 100000 in
lemma sum_s6 : ∑ i ∈ s6, i = w6 := by decide

set_option maxRecDepth 100000 in
lemma sum_t6 : ∑ i ∈ t6, i = 190855950285 + 1 := by decide

/-- **The witness is abundant.** Exhibit `t6`: its sum is `w6 + 1`, every member is a proper divisor, and a
finite sum over a subset can only grow. -/
theorem w6_abundant : w6.Abundant := by
  have hsub : t6 ⊆ w6.properDivisors := Finset.subset_iff.mpr t6_subset_properDivisors
  have hle : ∑ i ∈ t6, i ≤ ∑ i ∈ w6.properDivisors, i :=
    Finset.sum_le_sum_of_subset_of_nonneg hsub (fun i _ _ => Nat.zero_le _)
  have hgt : w6 < ∑ i ∈ t6, i := by
    rw [sum_t6]
    exact Nat.lt_add_of_pos_right (by decide)
  exact hgt.trans_le hle

/-- **The witness is pseudoperfect**, with `s6` as the witness subset. No powerset search. -/
theorem w6_pseudoperfect : w6.Pseudoperfect :=
  ⟨by decide, s6, Finset.subset_iff.mpr s6_subset_properDivisors, sum_s6⟩


def w7 : ℕ := 197325643515

lemma w7_eq : w7 = 3 * 5 * 7 * 11 * 13 * 17 * 19 * 23 * 29 * 61 := by decide

/-- Greedy descent over the proper divisors of `w7`: 45 of them sum to `w7`. -/
def s7 : Finset ℕ :=
    {65775214505, 39465128703, 28189377645, 17938694865, 15178895655, 13155042901,
      11607390795, 5979564955, 35547765, 780045, 5681}

/-- The same set plus the divisor `1`, the least proper divisor outside the greedy set. -/
def t7 : Finset ℕ := insert 1 s7

set_option maxRecDepth 100000 in
lemma s7_subset_properDivisors : ∀ d ∈ s7, d ∈ w7.properDivisors := by
  intro d hd
  rw [w7_eq]
  simp [s7] at hd
  rcases hd with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  all_goals exact Nat.mem_properDivisors.mpr ⟨by norm_num, by norm_num⟩

set_option maxRecDepth 100000 in
lemma t7_subset_properDivisors : ∀ d ∈ t7, d ∈ w7.properDivisors := by
  intro d hd
  simp only [t7, Finset.mem_insert] at hd
  rcases hd with rfl | hd
  · exact Nat.mem_properDivisors.mpr ⟨by decide, by decide⟩
  · exact s7_subset_properDivisors d hd

set_option maxRecDepth 100000 in
lemma sum_s7 : ∑ i ∈ s7, i = w7 := by decide

set_option maxRecDepth 100000 in
lemma sum_t7 : ∑ i ∈ t7, i = 197325643515 + 1 := by decide

/-- **The witness is abundant.** Exhibit `t7`: its sum is `w7 + 1`, every member is a proper divisor, and a
finite sum over a subset can only grow. -/
theorem w7_abundant : w7.Abundant := by
  have hsub : t7 ⊆ w7.properDivisors := Finset.subset_iff.mpr t7_subset_properDivisors
  have hle : ∑ i ∈ t7, i ≤ ∑ i ∈ w7.properDivisors, i :=
    Finset.sum_le_sum_of_subset_of_nonneg hsub (fun i _ _ => Nat.zero_le _)
  have hgt : w7 < ∑ i ∈ t7, i := by
    rw [sum_t7]
    exact Nat.lt_add_of_pos_right (by decide)
  exact hgt.trans_le hle

/-- **The witness is pseudoperfect**, with `s7` as the witness subset. No powerset search. -/
theorem w7_pseudoperfect : w7.Pseudoperfect :=
  ⟨by decide, s7, Finset.subset_iff.mpr s7_subset_properDivisors, sum_s7⟩


def w8 : ℕ := 216734723205

lemma w8_eq : w8 = 3 * 5 * 7 * 11 * 13 * 17 * 19 * 23 * 29 * 67 := by decide

/-- Greedy descent over the proper divisors of `w8`: 45 of them sum to `w8`. -/
def s8 : Finset ℕ :=
    {72244907735, 43346944641, 30962103315, 19703156655, 16671901785, 14448981547,
      12749101365, 6567718885, 38326211, 1564115, 16951}

/-- The same set plus the divisor `1`, the least proper divisor outside the greedy set. -/
def t8 : Finset ℕ := insert 1 s8

set_option maxRecDepth 100000 in
lemma s8_subset_properDivisors : ∀ d ∈ s8, d ∈ w8.properDivisors := by
  intro d hd
  rw [w8_eq]
  simp [s8] at hd
  rcases hd with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  all_goals exact Nat.mem_properDivisors.mpr ⟨by norm_num, by norm_num⟩

set_option maxRecDepth 100000 in
lemma t8_subset_properDivisors : ∀ d ∈ t8, d ∈ w8.properDivisors := by
  intro d hd
  simp only [t8, Finset.mem_insert] at hd
  rcases hd with rfl | hd
  · exact Nat.mem_properDivisors.mpr ⟨by decide, by decide⟩
  · exact s8_subset_properDivisors d hd

set_option maxRecDepth 100000 in
lemma sum_s8 : ∑ i ∈ s8, i = w8 := by decide

set_option maxRecDepth 100000 in
lemma sum_t8 : ∑ i ∈ t8, i = 216734723205 + 1 := by decide

/-- **The witness is abundant.** Exhibit `t8`: its sum is `w8 + 1`, every member is a proper divisor, and a
finite sum over a subset can only grow. -/
theorem w8_abundant : w8.Abundant := by
  have hsub : t8 ⊆ w8.properDivisors := Finset.subset_iff.mpr t8_subset_properDivisors
  have hle : ∑ i ∈ t8, i ≤ ∑ i ∈ w8.properDivisors, i :=
    Finset.sum_le_sum_of_subset_of_nonneg hsub (fun i _ _ => Nat.zero_le _)
  have hgt : w8 < ∑ i ∈ t8, i := by
    rw [sum_t8]
    exact Nat.lt_add_of_pos_right (by decide)
  exact hgt.trans_le hle

/-- **The witness is pseudoperfect**, with `s8` as the witness subset. No powerset search. -/
theorem w8_pseudoperfect : w8.Pseudoperfect :=
  ⟨by decide, s8, Finset.subset_iff.mpr s8_subset_properDivisors, sum_s8⟩


def w9 : ℕ := 229674109665

lemma w9_eq : w9 = 3 * 5 * 7 * 11 * 13 * 17 * 19 * 23 * 29 * 71 := by decide

/-- Greedy descent over the proper divisors of `w9`: 45 of them sum to `w9`. -/
def s9 : Finset ℕ :=
    {76558036555, 45934821933, 32810587095, 20879464515, 17667239205, 15311607311,
      13510241745, 6959821505, 42010995, 273847, 4899, 57, 3}

/-- The same set plus the divisor `1`, the least proper divisor outside the greedy set. -/
def t9 : Finset ℕ := insert 1 s9

set_option maxRecDepth 100000 in
lemma s9_subset_properDivisors : ∀ d ∈ s9, d ∈ w9.properDivisors := by
  intro d hd
  rw [w9_eq]
  simp [s9] at hd
  rcases hd with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  all_goals exact Nat.mem_properDivisors.mpr ⟨by norm_num, by norm_num⟩

set_option maxRecDepth 100000 in
lemma t9_subset_properDivisors : ∀ d ∈ t9, d ∈ w9.properDivisors := by
  intro d hd
  simp only [t9, Finset.mem_insert] at hd
  rcases hd with rfl | hd
  · exact Nat.mem_properDivisors.mpr ⟨by decide, by decide⟩
  · exact s9_subset_properDivisors d hd

set_option maxRecDepth 100000 in
lemma sum_s9 : ∑ i ∈ s9, i = w9 := by decide

set_option maxRecDepth 100000 in
lemma sum_t9 : ∑ i ∈ t9, i = 229674109665 + 1 := by decide

/-- **The witness is abundant.** Exhibit `t9`: its sum is `w9 + 1`, every member is a proper divisor, and a
finite sum over a subset can only grow. -/
theorem w9_abundant : w9.Abundant := by
  have hsub : t9 ⊆ w9.properDivisors := Finset.subset_iff.mpr t9_subset_properDivisors
  have hle : ∑ i ∈ t9, i ≤ ∑ i ∈ w9.properDivisors, i :=
    Finset.sum_le_sum_of_subset_of_nonneg hsub (fun i _ _ => Nat.zero_le _)
  have hgt : w9 < ∑ i ∈ t9, i := by
    rw [sum_t9]
    exact Nat.lt_add_of_pos_right (by decide)
  exact hgt.trans_le hle

/-- **The witness is pseudoperfect**, with `s9` as the witness subset. No powerset search. -/
theorem w9_pseudoperfect : w9.Pseudoperfect :=
  ⟨by decide, s9, Finset.subset_iff.mpr s9_subset_properDivisors, sum_s9⟩


def w10 : ℕ := 236143802895

lemma w10_eq : w10 = 3 * 5 * 7 * 11 * 13 * 17 * 19 * 23 * 29 * 73 := by decide

/-- Greedy descent over the proper divisors of `w10`: 45 of them sum to `w10`. -/
def s10 : Finset ℕ :=
    {78714600965, 47228760579, 33734828985, 21467618445, 18164907915, 15742920193,
      13890811935, 7155872815, 42010995, 1448655, 20995, 399, 19}

/-- The same set plus the divisor `1`, the least proper divisor outside the greedy set. -/
def t10 : Finset ℕ := insert 1 s10

set_option maxRecDepth 100000 in
lemma s10_subset_properDivisors : ∀ d ∈ s10, d ∈ w10.properDivisors := by
  intro d hd
  rw [w10_eq]
  simp [s10] at hd
  rcases hd with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  all_goals exact Nat.mem_properDivisors.mpr ⟨by norm_num, by norm_num⟩

set_option maxRecDepth 100000 in
lemma t10_subset_properDivisors : ∀ d ∈ t10, d ∈ w10.properDivisors := by
  intro d hd
  simp only [t10, Finset.mem_insert] at hd
  rcases hd with rfl | hd
  · exact Nat.mem_properDivisors.mpr ⟨by decide, by decide⟩
  · exact s10_subset_properDivisors d hd

set_option maxRecDepth 100000 in
lemma sum_s10 : ∑ i ∈ s10, i = w10 := by decide

set_option maxRecDepth 100000 in
lemma sum_t10 : ∑ i ∈ t10, i = 236143802895 + 1 := by decide

/-- **The witness is abundant.** Exhibit `t10`: its sum is `w10 + 1`, every member is a proper divisor, and a
finite sum over a subset can only grow. -/
theorem w10_abundant : w10.Abundant := by
  have hsub : t10 ⊆ w10.properDivisors := Finset.subset_iff.mpr t10_subset_properDivisors
  have hle : ∑ i ∈ t10, i ≤ ∑ i ∈ w10.properDivisors, i :=
    Finset.sum_le_sum_of_subset_of_nonneg hsub (fun i _ _ => Nat.zero_le _)
  have hgt : w10 < ∑ i ∈ t10, i := by
    rw [sum_t10]
    exact Nat.lt_add_of_pos_right (by decide)
  exact hgt.trans_le hle

/-- **The witness is pseudoperfect**, with `s10` as the witness subset. No powerset search. -/
theorem w10_pseudoperfect : w10.Pseudoperfect :=
  ⟨by decide, s10, Finset.subset_iff.mpr s10_subset_properDivisors, sum_s10⟩


def w11 : ℕ := 255552882585

lemma w11_eq : w11 = 3 * 5 * 7 * 11 * 13 * 17 * 19 * 23 * 29 * 79 := by decide

/-- Greedy descent over the proper divisors of `w11`: 45 of them sum to `w11`. -/
def s11 : Finset ℕ :=
    {85184294195, 51110576517, 36507554655, 23232080235, 19657914045, 17036858839,
      15032522505, 7744026745, 46881835, 172615, 399}

/-- The same set plus the divisor `1`, the least proper divisor outside the greedy set. -/
def t11 : Finset ℕ := insert 1 s11

set_option maxRecDepth 100000 in
lemma s11_subset_properDivisors : ∀ d ∈ s11, d ∈ w11.properDivisors := by
  intro d hd
  rw [w11_eq]
  simp [s11] at hd
  rcases hd with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  all_goals exact Nat.mem_properDivisors.mpr ⟨by norm_num, by norm_num⟩

set_option maxRecDepth 100000 in
lemma t11_subset_properDivisors : ∀ d ∈ t11, d ∈ w11.properDivisors := by
  intro d hd
  simp only [t11, Finset.mem_insert] at hd
  rcases hd with rfl | hd
  · exact Nat.mem_properDivisors.mpr ⟨by decide, by decide⟩
  · exact s11_subset_properDivisors d hd

set_option maxRecDepth 100000 in
lemma sum_s11 : ∑ i ∈ s11, i = w11 := by decide

set_option maxRecDepth 100000 in
lemma sum_t11 : ∑ i ∈ t11, i = 255552882585 + 1 := by decide

/-- **The witness is abundant.** Exhibit `t11`: its sum is `w11 + 1`, every member is a proper divisor, and a
finite sum over a subset can only grow. -/
theorem w11_abundant : w11.Abundant := by
  have hsub : t11 ⊆ w11.properDivisors := Finset.subset_iff.mpr t11_subset_properDivisors
  have hle : ∑ i ∈ t11, i ≤ ∑ i ∈ w11.properDivisors, i :=
    Finset.sum_le_sum_of_subset_of_nonneg hsub (fun i _ _ => Nat.zero_le _)
  have hgt : w11 < ∑ i ∈ t11, i := by
    rw [sum_t11]
    exact Nat.lt_add_of_pos_right (by decide)
  exact hgt.trans_le hle

/-- **The witness is pseudoperfect**, with `s11` as the witness subset. No powerset search. -/
theorem w11_pseudoperfect : w11.Pseudoperfect :=
  ⟨by decide, s11, Finset.subset_iff.mpr s11_subset_properDivisors, sum_s11⟩


def w12 : ℕ := 268492269045

lemma w12_eq : w12 = 3 * 5 * 7 * 11 * 13 * 17 * 19 * 23 * 29 * 83 := by decide

/-- Greedy descent over the proper divisors of `w12`: 45 of them sum to `w12`. -/
def s12 : Finset ℕ :=
    {89497423015, 53698453809, 38356038435, 24408388095, 20653251465, 17899484603,
      15793662885, 8136129365, 47478739, 1956955, 1653, 23, 3}

/-- The same set plus the divisor `1`, the least proper divisor outside the greedy set. -/
def t12 : Finset ℕ := insert 1 s12

set_option maxRecDepth 100000 in
lemma s12_subset_properDivisors : ∀ d ∈ s12, d ∈ w12.properDivisors := by
  intro d hd
  rw [w12_eq]
  simp [s12] at hd
  rcases hd with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  all_goals exact Nat.mem_properDivisors.mpr ⟨by norm_num, by norm_num⟩

set_option maxRecDepth 100000 in
lemma t12_subset_properDivisors : ∀ d ∈ t12, d ∈ w12.properDivisors := by
  intro d hd
  simp only [t12, Finset.mem_insert] at hd
  rcases hd with rfl | hd
  · exact Nat.mem_properDivisors.mpr ⟨by decide, by decide⟩
  · exact s12_subset_properDivisors d hd

set_option maxRecDepth 100000 in
lemma sum_s12 : ∑ i ∈ s12, i = w12 := by decide

set_option maxRecDepth 100000 in
lemma sum_t12 : ∑ i ∈ t12, i = 268492269045 + 1 := by decide

/-- **The witness is abundant.** Exhibit `t12`: its sum is `w12 + 1`, every member is a proper divisor, and a
finite sum over a subset can only grow. -/
theorem w12_abundant : w12.Abundant := by
  have hsub : t12 ⊆ w12.properDivisors := Finset.subset_iff.mpr t12_subset_properDivisors
  have hle : ∑ i ∈ t12, i ≤ ∑ i ∈ w12.properDivisors, i :=
    Finset.sum_le_sum_of_subset_of_nonneg hsub (fun i _ _ => Nat.zero_le _)
  have hgt : w12 < ∑ i ∈ t12, i := by
    rw [sum_t12]
    exact Nat.lt_add_of_pos_right (by decide)
  exact hgt.trans_le hle

/-- **The witness is pseudoperfect**, with `s12` as the witness subset. No powerset search. -/
theorem w12_pseudoperfect : w12.Pseudoperfect :=
  ⟨by decide, s12, Finset.subset_iff.mpr s12_subset_properDivisors, sum_s12⟩


end C23e470

#print axioms C23e470.w1_abundant
#print axioms C23e470.w1_pseudoperfect
#print axioms C23e470.w2_abundant
#print axioms C23e470.w2_pseudoperfect
#print axioms C23e470.w3_abundant
#print axioms C23e470.w3_pseudoperfect
#print axioms C23e470.w4_abundant
#print axioms C23e470.w4_pseudoperfect
#print axioms C23e470.w5_abundant
#print axioms C23e470.w5_pseudoperfect
#print axioms C23e470.w6_abundant
#print axioms C23e470.w6_pseudoperfect
#print axioms C23e470.w7_abundant
#print axioms C23e470.w7_pseudoperfect
#print axioms C23e470.w8_abundant
#print axioms C23e470.w8_pseudoperfect
#print axioms C23e470.w9_abundant
#print axioms C23e470.w9_pseudoperfect
#print axioms C23e470.w10_abundant
#print axioms C23e470.w10_pseudoperfect
#print axioms C23e470.w11_abundant
#print axioms C23e470.w11_pseudoperfect
#print axioms C23e470.w12_abundant
#print axioms C23e470.w12_pseudoperfect
