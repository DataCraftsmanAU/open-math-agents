import Mathlib

namespace OMABq

/-- Divisor shape for the `H`-leaves of the Erdos470 reduction `...R1.H1.R1.H1.R1.H2.R1`, where the leaf's `n` is
`b * q` with `q` prime and `1 < b`. Every divisor of `b` is a proper divisor of `n`. -/
private theorem divisors_subset_properDivisors_mul {b q : ℕ} (hb : 1 < b) (hq : Nat.Prime q) :
    b.divisors ⊆ (b * q).properDivisors := by
  intro d hd
  have hdvd : d ∣ b := (Nat.mem_divisors.mp hd).1
  have hpos : 0 < b := by omega
  have hle : d ≤ b := Nat.le_of_dvd hpos hdvd
  have hlt : b < b * q := by
    have h := Nat.mul_lt_mul_of_pos_left (Nat.Prime.one_lt hq) hpos
    simpa [Nat.mul_one] using h
  exact Nat.mem_properDivisors.mpr ⟨Nat.dvd_trans hdvd (Nat.dvd_mul_right b q), Nat.lt_of_le_of_lt hle hlt⟩

/-- The `q`-side of the same shape: `q * e` is a proper divisor of `b * q` for every proper divisor `e` of `b`.
These are the divisors a charge gets moved onto, and they are disjoint from the divisors of `b` because
`b.Coprime q`. -/
private theorem mul_mem_properDivisors_mul {b q e : ℕ} (hq : Nat.Prime q)
    (he : e ∈ b.properDivisors) : q * e ∈ (b * q).properDivisors := by
  have hqpos : 0 < q := Nat.Prime.pos hq
  have hee : e < b := (Nat.mem_properDivisors.mp he).2
  obtain ⟨f, hf⟩ := (Nat.mem_properDivisors.mp he).1
  refine Nat.mem_properDivisors.mpr ⟨?_, by rw [Nat.mul_comm b q]; exact Nat.mul_lt_mul_of_pos_left hee hqpos⟩
  rw [hf]
  exact ⟨f, by ring⟩

/-- The bridge for every `H`-leaf of this reduction. The leaf asks for `E` as a subsum of the proper divisors of `n`
that are at most `E`, and a subsum of `b.divisors` equal to `E` already delivers it: those divisors are proper
divisors of `n`, and a nonnegative part of a sum of `E` is at most `E`. Read together with the leaf hypothesis
`hA` (no subsum of `b.divisors` hits `E`), this places all the work inside the density hypothesis `hD`: the leaf is
the statement that `hD` produces a `b.divisors` subsum of `E` that `hA` forbids. -/
private theorem goal_of_subsum_divisors {b q : ℕ} (hb : 1 < b) (hq : Nat.Prime q) {E : ℤ}
    {s : Finset ℕ} (hs : s ⊆ b.divisors) (hsum : ∑ d ∈ s, (d : ℤ) = E) :
    ∃ t ⊆ (b * q).properDivisors.filter (fun d : ℕ => (d : ℤ) ≤ E), ∑ d ∈ t, (d : ℤ) = E := by
  have hsub : s ⊆ (b * q).properDivisors :=
    Finset.Subset.trans hs (divisors_subset_properDivisors_mul hb hq)
  have hle : ∀ d ∈ s, (d : ℤ) ≤ E := by
    intro d hd
    have h := Finset.single_le_sum (fun x _ => Int.natCast_nonneg x) hd
    rw [hsum] at h
    exact h
  refine ⟨s, ?_, hsum⟩
  intro d hd
  rw [Finset.mem_filter]
  exact ⟨hsub hd, hle d hd⟩

/-- Proper divisors are divisors, by the membership API (the `filter` definition of `Nat.properDivisors` will not
unify its way through `Finset.filter_subset` at this pin). -/
private theorem properDivisors_subset_divisors {b : ℕ} (hb : 1 < b) :
    b.properDivisors ⊆ b.divisors := by
  intro x hx
  exact Nat.mem_divisors.mpr ⟨(Nat.mem_properDivisors.mp hx).1, by omega⟩

/-- `R` in the leaf's own notation: `x` is a subsum of the proper divisors of `b`. -/
private def subsumOf (b : ℕ) (x : ℤ) : Prop :=
  ∃ s ⊆ b.properDivisors, ∑ d ∈ s, (d : ℤ) = x

/-- The forward path an `H`-leaf takes. Coverage of the interval `[L, P - L]` by subsums of the proper divisors of
`b`, carried down to some `L <= E`, closes the leaf goal via `goal_of_subsum_divisors`. Paired with
`density_failure` this is the whole skeleton of the leaf: coverage proves the goal, and the density hypothesis
`hD` is what makes coverage affordable at `L = E`. -/
private theorem goal_of_coverage {b q : ℕ} (hb : 1 < b) (hq : Nat.Prime q) {E L P : ℤ}
    (hcover : ∀ y : ℤ, L ≤ y → y ≤ P - L → subsumOf b y) (hLE : L ≤ E) (hEP : E ≤ P - L) :
    ∃ t ⊆ (b * q).properDivisors.filter (fun d : ℕ => (d : ℤ) ≤ E), ∑ d ∈ t, (d : ℤ) = E := by
  obtain ⟨s, hs, hsum⟩ := hcover E hLE hEP
  have hsub : s ⊆ b.divisors := hs.trans (properDivisors_subset_divisors hb)
  exact goal_of_subsum_divisors hb hq hsub hsum

/-- `L := E` is absurd, so the leaf's density hypothesis has to break down at `E`. Feeding `hD` at `L = E` gives
`E < E`, so one premise fails there: the size bound on `P`, the deficiency bound `2 <= b - P`, the coverage of
`[E, P - E]`, or the `g`-density below `P`. At `g = 1` the size bound reads `3 * (2E + 16) <= P`, so a leaf whose
other premises hold at `g = 1` obeys `6E + 48 > P`: the abundancy excess is a positive fraction of the divisor sum
of `b`. That is the quantitative shape of the whole `H`-family, and it is what a per-leaf proof has to feed on. -/
private theorem density_failure {b : ℕ} {E P G g : ℤ} (hE : 1 ≤ E)
    (hD : ∀ L : ℤ, 1 ≤ L → 1 ≤ g → (2 * g + 1) * (2 * L + 8 * g + 8) ≤ P → 2 ≤ (b : ℤ) - P →
      (∀ y : ℤ, L ≤ y → y ≤ P - L → subsumOf b y) →
      (∀ k : ℤ, 0 ≤ k → k < P → ∃ i : ℤ, subsumOf b i ∧ k - g < i ∧ i ≤ k) → E < L ∧ G < L)
    (hg : 1 ≤ g) (hP : (2 * g + 1) * (2 * E + 8 * g + 8) ≤ P) (hb2 : 2 ≤ (b : ℤ) - P)
    (hcov : ∀ y : ℤ, E ≤ y → y ≤ P - E → subsumOf b y)
    (hden : ∀ k : ℤ, 0 ≤ k → k < P → ∃ i : ℤ, subsumOf b i ∧ k - g < i ∧ i ≤ k) : False := by
  have h := hD E hE hg hP hb2 hcov hden
  omega

end OMABq
