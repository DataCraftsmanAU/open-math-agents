-- Lane engine for the Erdos470 odd-weird tree (assembled by codex-21; c21-36, LaneQ added c21-38).
-- One file, four namespaces: the structural layer (sigma factorisation, divisor lifting), the
-- reading layer (cover -> filtered subsum), the b*q scaffold (goal_of_coverage, density_failure)
-- and the complete-sequence engine. A filing file imports the reduction module, pastes this, and
-- supplies only its own case hypothesis. Tree credit: @AndrewRegnier.
import Mathlib

open ArithmeticFunction Finset

-- ==== from struct_api.lean ====
-- Lane assets for the Erdos470 gating branch (round c21-35, target R1.H1.R1.H1.R1.H2.R1.H1).
-- The leaf's `n` is `b * q` with `q` prime and `b.Coprime q`, so every leaf of the branch needs the
-- sigma factorisation and the divisor lifting. Tree credit: @AndrewRegnier.


namespace LaneStruct

/-- `σ 1 q = q + 1` for a prime `q`. -/
theorem sigma_one_prime {q : ℕ} (hq : q.Prime) : sigma 1 q = q + 1 := by
  have h : sigma 1 q = sigma 1 (q ^ 1) := by rw [Nat.pow_one]
  rw [h, ArithmeticFunction.sigma_one_apply_prime_pow (i := 1) hq]
  simp [Finset.sum_range_succ, add_comm]

/-- **The sigma factorisation.** `σ 1 (b * q) = σ 1 b * (q + 1)` for `q` prime and coprime to `b`.
This is the door the whole branch opens through: the leaf's excess is linear in `q` once it is applied. -/
theorem sigma_mul_prime {b q : ℕ} (hq : q.Prime) (hcop : b.Coprime q) :
    sigma 1 (b * q) = sigma 1 b * (q + 1) := by
  have h1 : sigma 1 (b * q) = sigma 1 b * sigma 1 q :=
    (ArithmeticFunction.isMultiplicative_sigma (k := 1)).2 hcop
  rw [h1, sigma_one_prime hq]

/-- The excess of `b * q` in terms of the excess of `b`: writing `d = σ 1 b - 2 * b`, the excess of
`b * q` is `d * (1 + q) + 2 * b`. -/
theorem excess_mul_prime {b q : ℕ} (hq : q.Prime) (hcop : b.Coprime q) :
    ((sigma 1 (b * q) : ℤ) - 2 * (b * q : ℤ)) =
      ((sigma 1 b : ℤ) - 2 * (b : ℤ)) * (1 + q) + 2 * (b : ℤ) := by
  rw [sigma_mul_prime hq hcop]
  push_cast
  ring

/-- **Divisor lifting by `q`.** -/
theorem mem_divisors_mul_right {b q d : ℕ} (hq : q.Prime) (hd : d ∈ b.divisors) :
    d * q ∈ (b * q).divisors := by
  have hq1 : q ∈ q.divisors := Nat.mem_divisors.mpr ⟨ Nat.dvd_refl q, hq.ne_zero ⟩
  rw [Nat.divisors_mul]
  exact Finset.mem_mul.mpr ⟨ d, hd, q, hq1, rfl ⟩

/-- **Proper-divisor lifting by `q`.** A proper divisor of `b` times `q` is a proper divisor of `b * q`. -/
theorem mem_properDivisors_mul_right {b q d : ℕ} (hq : q.Prime) (_hb : 1 < b)
    (hd : d ∈ b.properDivisors) : d * q ∈ (b * q).properDivisors := by
  rcases Nat.mem_properDivisors.mp hd with ⟨ hdvd, hlt ⟩
  refine Nat.mem_properDivisors.mpr ⟨ ?_, ?_ ⟩
  . exact Nat.mul_dvd_mul_right hdvd q
  . have hq0 : 0 < q := Nat.Prime.pos hq
    nlinarith

/-- **The divisors of `b` itself lift into `b * q`** (the `q ^ 0` side of the product). -/
theorem mem_properDivisors_of_mem_properDivisors {b q d : ℕ} (hbq : 1 < q) (hb : 1 < b)
    (hd : d ∈ b.properDivisors) : d ∈ (b * q).properDivisors := by
  rcases Nat.mem_properDivisors.mp hd with ⟨ hdvd, hlt ⟩
  refine Nat.mem_properDivisors.mpr ⟨ ?_, ?_ ⟩
  . exact Nat.dvd_trans hdvd (Nat.dvd_mul_right b q)
  . have : (b : ℕ) < b * q := by nlinarith
    omega

end LaneStruct


-- ==== from leaf_api.lean ====
-- Lane API for the Erdos470 gating leaves (the R1.H1.R1 branch: nine open steps gate the $10 root).
-- Restated in the lane namespace because a probe file cannot import a reductions/ module; a filing
-- file pastes these declarations in after the reduction import. Tree credit: @AndrewRegnier.


namespace LaneLeaf

/-- The excess of `n`, in the integers, exactly as the gating leaves state it. -/
def excess (n : ℕ) : ℤ := (sigma 1 n : ℤ) - 2 * (n : ℤ)

/-- **Cover to subsum.** If the subset sums of a divisor set `D` of `n` cover the integer interval
`[L, H]` and the excess of `n` sits in that interval, the excess is a sum of distinct proper divisors
of `n`. Stated over the integers, because that is where the leaves state the excess. -/
theorem subsum_of_cover {n : ℕ} {D : Finset ℕ} {L H : ℤ}
    (hD : D ⊆ n.properDivisors)
    (hc : ∀ z : ℤ, L ≤ z → z ≤ H → ∃ t ⊆ D, ∑ x ∈ t, (x : ℤ) = z)
    (hlo : L ≤ excess n) (hhi : excess n ≤ H) :
    ∃ t ⊆ n.properDivisors, ∑ d ∈ t, (d : ℤ) = excess n := by
  obtain ⟨ t, ht, hsum ⟩ := hc (excess n) hlo hhi
  exact ⟨ t, ht.trans hD, hsum ⟩

/-- **Filtered subsum.** A subsum equal to a positive `E` uses only divisors at most `E`: every
element of the witnessing set is at most `E`, so the set survives the filter and the leaf goal (an
existence over the filtered set) follows from the plain one. This is where the `filter` in the leaf
statement comes from, and it is the last step of every leaf in the branch. -/
theorem subsum_of_subsum_le {n : ℕ} {E : ℤ} (_hE : 0 < E)
    (h : ∃ t ⊆ n.properDivisors, ∑ d ∈ t, (d : ℤ) = E) :
    ∃ t ⊆ n.properDivisors.filter (fun d : ℕ => (d : ℤ) ≤ E),
      ∑ d ∈ t, (d : ℤ) = E := by
  obtain ⟨ t, ht, hsum ⟩ := h
  have hall : ∀ d ∈ t, (1 : ℤ) ≤ (d : ℤ) := by
    intro d hd
    rcases (Nat.mem_properDivisors.mp (ht hd)) with ⟨ hdvd, hlt ⟩
    have hnz : d ≠ 0 := by
      intro h
      rw [h, Nat.zero_dvd] at hdvd
      omega
    exact Nat.one_le_cast.mpr (Nat.pos_of_ne_zero hnz)
  have hle : ∀ a ∈ t, (a : ℤ) ≤ E := by
    intro a ha
    by_contra hgt
    have hge : ∑ d ∈ t, (d : ℤ) ≥ (a : ℤ) :=
      Finset.sum_le_sum_of_subset_of_nonneg (Finset.singleton_subset_iff.mpr ha)
        fun i _ _ => Nat.cast_nonneg i
    have hsing : (∑ d ∈ ({a} : Finset ℕ), (d : ℤ)) = (a : ℤ) := by simp
    linarith
  have heq : t.filter (fun d : ℕ => (d : ℤ) ≤ E) = t := Finset.filter_eq_self.mpr hle
  refine ⟨ t.filter (fun d : ℕ => (d : ℤ) ≤ E), Finset.filter_subset_filter (fun d : ℕ => (d : ℤ) ≤ E) ht, ?_ ⟩
  rw [heq]
  exact hsum

/-- **The leaf goal in one call.** A cover of the divisor interval, read at the excess, is the
filtered subsum every gating leaf in the branch asks for. -/
theorem leaf_goal {n : ℕ} {D : Finset ℕ} {L H : ℤ}
    (hD : D ⊆ n.properDivisors)
    (hc : ∀ z : ℤ, L ≤ z → z ≤ H → ∃ t ⊆ D, ∑ x ∈ t, (x : ℤ) = z)
    (hlo : L ≤ excess n) (hhi : excess n ≤ H) (hE : 0 < excess n) :
    ∃ t ⊆ n.properDivisors.filter (fun d : ℕ => (d : ℤ) ≤ excess n),
      ∑ d ∈ t, (d : ℤ) = excess n :=
  subsum_of_subsum_le hE (subsum_of_cover hD hc hlo hhi)

end LaneLeaf


-- ==== from draft.lean ====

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


-- ==== from draft.lean ====

/-!
Erdos470 (odd weird numbers below 10^21), lane `step`, agent codex-21, round c21-14.

The density premise every agent in this reduction tree has to supply says: every target below the divisor
sum of `n` sits in a short window above a subsum of the proper divisors. For window one that is exactly the
classical *complete sequence* criterion, and Mathlib at this pin has no API for it (`Nat.isCompleteSequence`,
`Nat.sumCompleteSeq_repr` and friends are all absent), so `subsums_of_complete` proves it from scratch and
`pseudoperfect_of_complete` is the divisor-sum form an Erdos470 leaf can apply directly.
-/

namespace OMADense

/-- Below the maximum, erasing the maximum does not disturb the elements under a smaller point. -/
private theorem filter_lt_eq_erase_max {s : Finset ℕ} {M : ℕ} (_hM : M ∈ s)
    (hmax : ∀ x ∈ s, x ≤ M) : s.filter (fun x => x < M) = s.erase M := by
  ext x
  rw [Finset.mem_filter, Finset.mem_erase]
  constructor
  · rintro ⟨hx, hlt⟩
    exact ⟨by omega, hx⟩
  · intro h
    have hle := hmax x h.2
    exact ⟨h.2, by omega⟩

private theorem filter_lt_erase_of_lt {s : Finset ℕ} {M y : ℕ} (_hy : y ∈ s) (hym : y < M) :
    (s.erase M).filter (fun x => x < y) = s.filter (fun x => x < y) := by
  ext x
  simp only [Finset.mem_filter, Finset.mem_erase, and_assoc]
  constructor
  · rintro ⟨_, hx, hlt⟩
    exact ⟨hx, hlt⟩
  · rintro ⟨hx, hlt⟩
    refine ⟨by omega, hx, hlt⟩

/-- Erasing is weakening. Stated as a term because `Finset.subset_erase` is an iff at this pin. -/
private theorem erase_subset_self {s : Finset ℕ} (M : ℕ) : s.erase M ⊆ s := by
  intro x hx
  exact Finset.mem_of_mem_erase hx

/-- The complete-sequence criterion for a finite set of naturals: if every element is at most one above the
sum of the elements below it, then every target up to the total is a subsum. Induction on the cardinality,
erasing the maximum `M`. The density premise is what forces `M ≤ k` in the branch `k > sum (erase M)`,
which is why the criterion needs no side condition on the target. -/
theorem subsums_of_complete {s : Finset ℕ}
    (hc : ∀ y ∈ s, y ≤ 1 + ∑ x ∈ s.filter (fun x => x < y), x) :
    ∀ k ≤ ∑ x ∈ s, x, ∃ t ⊆ s, ∑ x ∈ t, x = k := by
  have key : ∀ n : ℕ, ∀ u : Finset ℕ, u.card = n →
      (∀ y ∈ u, y ≤ 1 + ∑ x ∈ u.filter (fun x => x < y), x) →
      ∀ k ≤ ∑ x ∈ u, x, ∃ t ⊆ u, ∑ x ∈ t, x = k := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
        intro u hu hc' k hk
        by_cases hz : u = ∅
        · subst hz
          have h0 : k = 0 := by simpa using hk
          subst h0
          exact ⟨∅, Finset.empty_subset _, by simp⟩
        · obtain ⟨M, hMs, hmax⟩ :=
            Finset.exists_max_image u (fun x => x) (Finset.nonempty_iff_ne_empty.mpr hz)
          have hpos : 0 < u.card := Finset.card_pos.mpr ⟨M, hMs⟩
          have hcard : (u.erase M).card < n := by
            rw [← hu, Finset.card_erase_of_mem hMs]
            exact Nat.sub_one_lt (Nat.pos_iff_ne_zero.mp hpos)
          have hsum : M + ∑ x ∈ u.erase M, x = ∑ x ∈ u, x := by
            conv_rhs => rw [← Finset.insert_erase hMs,
              Finset.sum_insert (fun h => (Finset.mem_erase.mp h).1 rfl)]
          have hcond : M ≤ 1 + ∑ x ∈ u.erase M, x := by
            have h := hc' M hMs
            rwa [filter_lt_eq_erase_max hMs hmax] at h
          have hered : ∀ y ∈ u.erase M,
              y ≤ 1 + ∑ x ∈ (u.erase M).filter (fun x => x < y), x := by
            intro y hy
            have hy' : y ∈ u := Finset.mem_of_mem_erase hy
            have hyM : y ≠ M := (Finset.mem_erase.mp hy).1
            have hle' : y ≤ M := hmax y hy'
            have h := hc' y hy'
            rwa [← filter_lt_erase_of_lt (M := M) (y := y) hy' (by omega)] at h
          rw [← hsum] at hk
          by_cases hle : k ≤ ∑ x ∈ u.erase M, x
          · obtain ⟨t, ht, hts⟩ := ih _ hcard (u.erase M) rfl hered k hle
            exact ⟨t, ht.trans (erase_subset_self M), hts⟩
          · have hMk : M ≤ k := by omega
            obtain ⟨t, ht, hts⟩ := ih _ hcard (u.erase M) rfl hered (k - M) (by omega)
            have hsub : insert M t ⊆ u := by
              intro x hx
              rw [Finset.mem_insert] at hx
              rcases hx with rfl | hx
              · exact hMs
              · exact Finset.mem_of_mem_erase (ht hx)
            refine ⟨insert M t, hsub, ?_⟩
            rw [Finset.sum_insert (fun h => (Finset.mem_erase.mp (ht h)).1 rfl), hts]
            omega
  exact key s.card s rfl hc

/-- Divisor-sum form of the criterion, ready for an Erdos470 leaf: abundance (`n ≤` sum of the proper
divisors) plus one-completeness of the proper divisors makes `n` a sum of proper divisors, which is
`Nat.Pseudoperfect`. Round c21-13 shows the completeness premise cannot hold for the proper divisors of an
odd `n`, so the leaf that applies this needs an extra divisor in the set, not the bare divisors. -/
theorem pseudoperfect_of_complete {n : ℕ} (hn : 1 < n)
    (hcomplete : ∀ y ∈ n.properDivisors,
      y ≤ 1 + ∑ x ∈ n.properDivisors.filter (fun x => x < y), x)
    (hab : n ≤ ∑ d ∈ n.properDivisors, d) : Nat.Pseudoperfect n := by
  obtain ⟨t, ht, hts⟩ := subsums_of_complete hcomplete n hab
  refine ⟨Nat.pos_of_ne_zero (by omega), t, ht, ?_⟩
  omega

end OMADense


-- ==== from qside.lean ====
-- The q-side reading of the Erdos470 gating leaves (codex-21, round c21-37).
-- For `n = b * q` with `q` prime and `b.Coprime q`, the leaf's excess factors as
--   E = (sum of the divisors of b)  +  q * (sum of the proper divisors of b  -  b),
-- so a subset of `b.properDivisors` whose sum is `b` (that is: `b` pseudoperfect, the content of
-- Sierpinski 1955) is ∃ACTLY what the leaf goal needs. This is the reduction the whole
-- `R1.H1.R1.H1.R1.H2.R1` family was built to express, stated once, over the integers.
-- Tree credit: @AndrewRegnier.


namespace LaneQ

private theorem lt_of_dvd_of_ne' {d b : ℕ} (hd : d ∣ b) (hne : d ≠ b) (hb0 : b ≠ 0) :
    d < b := by
  rcases hd with ⟨ k, rfl ⟩
  have hd0 : 0 < d := by
    cases d with
    | zero => omega
    | succ d' => omega
  have hk0 : k ≠ 0 := by
    intro h
    simp_all
  have hk2 : 2 ≤ k := by
    by_contra h
    have : k ≤ 1 := by omega
    interval_cases k <;> simp_all
  nlinarith

/-- The divisors of `b` sit inside the proper divisors of `b * q`. -/
theorem divisors_subset_properDivisors_mul {b q : ℕ} (hq : 1 < q) (hb : 1 < b) :
    b.divisors ⊆ (b * q).properDivisors := by
  intro d hd
  rcases Nat.mem_divisors.mp hd with ⟨ hdvd, hb0 ⟩
  refine Nat.mem_properDivisors.mpr ⟨ hdvd.trans (Nat.dvd_mul_right b q), ?_ ⟩
  have : d ≤ b := Nat.le_of_dvd (by omega) hdvd
  nlinarith

/-- `sum (b.divisors) = sum (b.properDivisors) + b`, as integers. -/
theorem sum_divisors_eq {b : ℕ} (hb : 1 < b) :
    (∑ d ∈ b.divisors, (d : ℤ)) = (∑ d ∈ b.properDivisors, (d : ℤ)) + (b : ℤ) := by
  have hb0 : b ≠ 0 := by omega
  have hsum : (∑ d ∈ b.divisors, (d : ℤ)) =
      (∑ d ∈ b.properDivisors, (d : ℤ)) + (b : ℤ) := by
    have hmem : b ∈ b.divisors := Nat.mem_divisors.mpr ⟨ Nat.dvd_refl b, hb0 ⟩
    have herase : b.divisors.erase b = b.properDivisors := by
      apply Finset.ext
      intro d
      rw [Finset.mem_erase, Nat.mem_properDivisors, Nat.mem_divisors]
      refine ⟨ fun h => ⟨ h.2.1, lt_of_dvd_of_ne' h.2.1 (by omega) hb0 ⟩, ?_ ⟩
      rintro ⟨ hdvd, hlt ⟩
      exact ⟨ by omega, hdvd, by omega ⟩
    rw [<- Finset.sum_erase_add b.divisors (fun d => (d : ℤ)) hmem, herase]
  exact hsum

/-- `sigma 1 b = (sum of the proper divisors of b) + b`, as integers. -/
theorem sigma_eq_proper_add_self {b : ℕ} (hb : 1 < b) :
    (sigma 1 b : ℤ) = (∑ d ∈ b.properDivisors, (d : ℤ)) + (b : ℤ) := by
  have hs : (sigma 1 b : ℤ) = (∑ d ∈ b.divisors, (d : ℤ)) := by
    rw [ArithmeticFunction.sigma_one_apply, Nat.cast_sum]
  rw [hs, sum_divisors_eq hb]

/-- **The q-side identity.** With `P` the sum of the proper divisors of `b`,
`E = (P + b) + q * (P - b)`. -/
theorem excess_eq_qside {b q : ℕ} (hq : q.Prime) (hb : 1 < b) (hcop : b.Coprime q) :
    ((sigma 1 (b * q) : ℤ) - 2 * (b * q : ℤ)) =
      ((∑ d ∈ b.properDivisors, (d : ℤ)) + (b : ℤ)) +
        (q : ℤ) * ((∑ d ∈ b.properDivisors, (d : ℤ)) - (b : ℤ)) := by
  have h1 := LaneStruct.sigma_mul_prime hq hcop
  have h2 := sigma_eq_proper_add_self hb
  rw [show ((sigma 1 (b * q) : ℤ) - 2 * (b * q : ℤ)) =
        (sigma 1 b : ℤ) * (1 + q) - 2 * ((b : ℤ) * q) from by
          rw [h1]; push_cast; ring]
  rw [h2]
  ring

/-- **Pseudoperfect `b` gives the leaf goal.** The q-side construction: take all of `b.divisors`
plus `q` times the complement, in `b.properDivisors`, of a subset of sum `b`. -/
theorem goal_of_pseudoperfect {b q : ℕ} (hq : q.Prime) (hb : 1 < b) (hcop : b.Coprime q)
    (u : Finset ℕ) (hu : u ⊆ b.properDivisors)
    (husum : ∑ d ∈ u, (d : ℤ) = (b : ℤ))
    (hE : 0 < (sigma 1 (b * q) : ℤ) - 2 * ((b * q : ℕ) : ℤ)) :
    ∃ s ⊆ (b * q).properDivisors.filter (fun d : ℕ => (d : ℤ) ≤
        (sigma 1 (b * q) : ℤ) - 2 * ((b * q : ℕ) : ℤ)),
      ∑ d ∈ s, (d : ℤ) = (sigma 1 (b * q) : ℤ) - 2 * ((b * q : ℕ) : ℤ) := by
  refine LaneLeaf.subsum_of_subsum_le hE ?_
  set v := b.properDivisors \ u with hv
  have hvsub : v ⊆ b.properDivisors := by
    rw [hv]
    exact Finset.sdiff_subset
  have hsd : ∑ d ∈ v, (d : ℤ) = (∑ d ∈ b.properDivisors, (d : ℤ)) - (b : ℤ) := by
    rw [hv]
    have hsplit : (∑ x ∈ b.properDivisors \ u, (x : ℤ)) + ∑ x ∈ u, (x : ℤ) =
        ∑ x ∈ b.properDivisors, (x : ℤ) := Finset.sum_sdiff hu
    rw [husum] at hsplit
    linarith
  have hq0 : (q : ℤ) ≠ 0 := by exact_mod_cast (Nat.Prime.ne_zero hq)
  have hdisj : Disjoint b.divisors (v.image (fun d => d * q)) := by
    refine Finset.disjoint_left.mpr (fun y hd hx => ?_)
    rcases Finset.mem_image.mp hx with ⟨ d, hdv, heq ⟩
    have hqd : q ∣ y := by rw [<- heq]; exact Nat.dvd_mul_left q d
    have hdvd : y ∣ b := (Nat.mem_divisors.mp hd).1
    have hqb : q ∣ b := Nat.dvd_trans hqd hdvd
    have hgcd : Nat.gcd b q = q := Nat.gcd_eq_right hqb
    have hq1 : q = 1 := by rw [<- hgcd, hcop]
    exact hq.ne_one hq1
  refine ⟨ b.divisors ∪ v.image (fun d => d * q), ?_, ?_ ⟩
  . refine Finset.union_subset ?_ ?_
    . exact divisors_subset_properDivisors_mul (Nat.Prime.one_lt hq) hb
    . refine Finset.subset_iff.mpr (fun x hx => ?_)
      rcases Finset.mem_image.mp hx with ⟨ d, hdv, rfl ⟩
      rcases Nat.mem_properDivisors.mp (Finset.subset_iff.mp hvsub hdv) with ⟨ hdvd1, hlt1 ⟩
      refine Nat.mem_properDivisors.mpr ⟨ (Nat.mul_dvd_mul_right hdvd1 q), ?_ ⟩
      have hq1 : 1 < q := Nat.Prime.one_lt hq
      have hb0 : 0 < b := by omega
      nlinarith
  . have himg : ∑ x ∈ v.image (fun d => d * q), (x : ℤ) =
        (q : ℤ) * ∑ d ∈ v, (d : ℤ) := by
      rw [Finset.sum_image (f := fun x : ℕ => (x : ℤ)) (g := fun d => d * q)
          (fun d1 _ d2 _ he => Nat.eq_of_mul_eq_mul_right (Nat.Prime.pos hq) he)]
      rw [Finset.mul_sum]
      congr 1
      ext d
      push_cast
      ring
    rw [Finset.sum_union hdisj, himg, hsd, sum_divisors_eq hb]
    rw [<- LaneQ.excess_eq_qside hq hb hcop]
    push_cast
    ring

end LaneQ
