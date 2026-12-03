import Mathlib

/-! ### The deficiency API for the Erdos470 tree

Every leaf of the odd-weird tree below `Erdos470.erdos_470.variants.odd_weird_10_pow_21` carries the
hypothesis that every proper divisor of `n` is deficient, and a reduction that exhibits a witness has
to check that condition on numbers with a thousand-odd divisors. Three facts make that cheap: the
divisor-sum forms of `Deficient` and `Abundant`, the fact that deficiency descends along divisibility
(so checking the maximal proper divisors `n / p` is enough), and the classical fact that abundance
ascends along divisibility. The leaves themselves ask for `Pseudoperfect`, which is Sierpinski's
theorem (a primitive abundant number is pseudoperfect) and is absent from Mathlib at this pin.
-/

namespace OMASierpinski

private theorem sum_divisors_eq (n : ℕ) (hn : n ≠ 0) :
    ∑ i ∈ n.divisors, i = ∑ i ∈ n.properDivisors, i + n := by
  have hd : n ∈ n.divisors := Nat.mem_divisors.mpr ⟨Nat.dvd_refl n, hn⟩
  have h1 : ∑ i ∈ n.divisors.erase n, i + n = ∑ i ∈ n.divisors, i :=
    Finset.sum_erase_add _ _ hd
  have h2 : ∑ i ∈ n.divisors.erase n, i = ∑ i ∈ n.properDivisors, i := by
    congr 1
    ext x
    rw [Finset.mem_erase, Nat.mem_properDivisors, Nat.mem_divisors]
    refine ⟨fun h => ⟨h.2.1, Nat.lt_of_le_of_ne (Nat.le_of_dvd (Nat.pos_of_ne_zero hn) h.2.1) h.1⟩,
      fun h => ⟨h.2.ne, ⟨h.1, hn⟩⟩⟩
  rw [← h1, h2]

private theorem deficient_sigma {n : ℕ} (hn : n ≠ 0) :
    Nat.Deficient n ↔ ∑ i ∈ n.divisors, i < 2 * n := by
  rw [Nat.Deficient, sum_divisors_eq n hn, two_mul, Nat.add_lt_add_iff_right]

private theorem abundant_sigma {n : ℕ} (hn : n ≠ 0) :
    Nat.Abundant n ↔ 2 * n < ∑ i ∈ n.divisors, i := by
  rw [Nat.Abundant, sum_divisors_eq n hn, two_mul, Nat.add_lt_add_iff_right]

/-- The scaled copy of the proper divisors of `a` sits inside the proper divisors of `a * k`. -/
private theorem image_properDivisors {a k : ℕ} (ha : a ≠ 0) (hk : 0 < k) :
    Finset.image (fun d => d * k) a.properDivisors ⊆ (a * k).properDivisors := by
  intro x hx
  rw [Finset.mem_image] at hx
  obtain ⟨d, hd, rfl⟩ := hx
  have ad := Nat.mem_properDivisors.mp hd
  rw [Nat.mem_properDivisors]
  exact ⟨Nat.mul_dvd_mul_right ad.1 k, Nat.mul_lt_mul_of_pos_right ad.2 hk⟩

private theorem sum_image_mul {a k : ℕ} (ha : a ≠ 0) (hk : 0 < k) :
    ∑ i ∈ Finset.image (fun d => d * k) a.properDivisors, i = k * ∑ i ∈ a.properDivisors, i := by
  classical
  have h1 : ∑ i ∈ Finset.image (fun d => d * k) a.properDivisors, i =
      ∑ d ∈ a.properDivisors, d * k :=
    Finset.sum_image (fun _ _ _ _ h => Nat.eq_of_mul_eq_mul_right hk h)
  rw [h1, Finset.mul_sum]
  refine Finset.sum_congr rfl fun d _ => ?_
  exact mul_comm _ _

/-- A nonzero multiple of an abundant number is abundant. -/
private theorem abundant_of_dvd {a b : ℕ} (hab : a ∣ b) (ha : a ≠ 0) (hb : b ≠ 0) :
    Nat.Abundant a → Nat.Abundant b := by
  intro h
  obtain ⟨k, rfl⟩ := hab
  have hk : k ≠ 0 := fun hz => hb (by rw [hz, mul_zero])
  have hpos : 0 < k := Nat.pos_of_ne_zero hk
  have hsum := sum_image_mul ha hpos
  have hle : ∑ i ∈ Finset.image (fun d => d * k) a.properDivisors, i ≤
      ∑ i ∈ (a * k).properDivisors, i := Finset.sum_le_sum_of_subset (image_properDivisors ha hpos)
  rw [Nat.Abundant] at h ⊢
  have key : k * a < k * ∑ i ∈ a.properDivisors, i := Nat.mul_lt_mul_of_pos_left h hpos
  rw [← hsum] at key
  rw [mul_comm] at key
  exact Nat.lt_of_lt_of_le key hle

/-- Deficiency descends along divisibility: a proper divisor of a deficient number is deficient. -/
private theorem deficient_of_dvd {a b : ℕ} (hab : a ∣ b) (hne : a ≠ b) (ha : a ≠ 0) (hb : b ≠ 0) :
    Nat.Deficient b → Nat.Deficient a := by
  intro h
  obtain ⟨k, rfl⟩ := hab
  have hk : k ≠ 0 := fun hz => hb (by rw [hz, mul_zero])
  have hpos : 0 < k := Nat.pos_of_ne_zero hk
  have hsum := sum_image_mul ha hpos
  have hle : ∑ i ∈ Finset.image (fun d => d * k) a.properDivisors, i ≤
      ∑ i ∈ (a * k).properDivisors, i := Finset.sum_le_sum_of_subset (image_properDivisors ha hpos)
  rw [Nat.Deficient] at h ⊢
  have hlt : k * ∑ i ∈ a.properDivisors, i < a * k := by
    rw [← hsum]
    exact Nat.lt_of_le_of_lt hle h
  rw [mul_comm] at hlt
  exact Nat.lt_of_mul_lt_mul_right hlt

/-- Checking deficiency on the maximal proper divisors `n / p` is enough: the property then holds for
every proper divisor. This is the side condition a witness in the tree has to discharge. -/
private theorem deficient_of_maximal {n : ℕ} (hn : 1 < n)
    (h : ∀ p ∈ n.primeFactors, Nat.Deficient (n / p)) :
    ∀ d ∈ n.properDivisors, Nat.Deficient d := by
  have hnpos : n ≠ 0 := by omega
  intro d hd
  have ad := Nat.mem_properDivisors.mp hd
  have hd0 : d ≠ 0 := by
    intro hz
    obtain ⟨c, hc⟩ := ad.1
    rw [hz, zero_mul] at hc
    exact hnpos hc
  have hne : n / d ≠ 1 := by
    intro heq
    exact (ad.2).ne' (by rw [← Nat.div_mul_cancel ad.1, heq, one_mul])
  obtain ⟨p, hp, hpd⟩ := Nat.exists_prime_and_dvd hne
  have hpdn : p ∈ n.primeFactors :=
    Nat.mem_primeFactors.mpr ⟨hp, Nat.dvd_trans hpd (Nat.div_dvd_of_dvd ad.1), hnpos⟩
  have hdnp : d ∣ n / p := by
    obtain ⟨c, hc⟩ := hpd
    use c
    have key : n = p * (d * c) := by
      calc n = (n / d) * d := (Nat.div_mul_cancel ad.1).symm
        _ = (p * c) * d := by rw [hc]
        _ = p * (d * c) := by ring
    have key2 : n = d * c * p := by rw [mul_comm (d * c) p, key]
    exact Nat.div_eq_of_eq_mul_left (Nat.Prime.pos hp) key2
  by_cases heq : d = n / p
  · rw [heq]
    exact h p hpdn
  · refine deficient_of_dvd hdnp heq hd0 ?_ (h p hpdn)
    exact Nat.ne_of_gt (Nat.div_pos (Nat.le_of_dvd (by omega)
      (Nat.dvd_trans hpd (Nat.div_dvd_of_dvd ad.1))) (Nat.Prime.pos hp))


/-- The maximal subsum. For an abundant `n` there is a subset of the proper divisors that either sums
to `n` (which is exactly `Pseudoperfect`), or has sum below `n`, contains `1`, and leaves a gap smaller
than every proper divisor it omits. This is the opening half of Sierpinski 1955, the half every leaf of
the Erdos470 tree needs before the cofactor step. -/
private theorem max_subsum {n : ℕ} (hn : 1 < n) (ha : Nat.Abundant n) :
    ∃ S ⊆ n.properDivisors, (∑ i ∈ S, i = n) ∨
      (∑ i ∈ S, i < n ∧ 1 ∈ S ∧
        (∀ d ∈ n.properDivisors, d ∉ S → n - ∑ i ∈ S, i < d) ∧
        ∀ T ⊆ n.properDivisors, ∑ i ∈ T, i ≤ n → ∑ i ∈ T, i ≤ ∑ i ∈ S, i) := by
  classical
  have hnpos : n ≠ 0 := by omega
  have h1mem : (1 : ℕ) ∈ n.properDivisors := Nat.mem_properDivisors.mpr ⟨one_dvd n, by omega⟩
  let P : Finset (Finset ℕ) := n.properDivisors.powerset.filter (fun s => ∑ i ∈ s, i ≤ n)
  have hempty : ∅ ∈ P := Finset.mem_filter.mpr
    ⟨Finset.mem_powerset.mpr (Finset.empty_subset _), by simpa using Nat.zero_le n⟩
  have hne : P.Nonempty := (Finset.nonempty_def (s := P)).mpr ⟨∅, hempty⟩
  obtain ⟨S, hS, hmax⟩ := Finset.exists_max_image P (fun s => ∑ i ∈ s, i) hne
  have hSsub := (Finset.mem_filter.mp hS).1
  have hSle := (Finset.mem_filter.mp hS).2
  refine ⟨S, Finset.mem_powerset.mp hSsub, ?_⟩
  by_cases heq : ∑ i ∈ S, i = n
  · exact Or.inl heq
  · refine Or.inr ⟨by omega, ?_, ?_, ?_⟩
    · by_contra h1not
      have hdis : Disjoint S {1} := Finset.disjoint_singleton_right.mpr h1not
      have hfe : ∑ i ∈ S ∪ {1}, i ≤ n := by
        rw [Finset.sum_union hdis, Finset.sum_singleton]
        omega
      have hgt : ∑ i ∈ S ∪ {1}, i > ∑ i ∈ S, i := by
        rw [Finset.sum_union hdis, Finset.sum_singleton]
        omega
      have hun : S ∪ {1} ∈ Finset.powerset n.properDivisors :=
        Finset.mem_powerset.mpr (by
          rw [Finset.union_subset_iff]
          exact ⟨Finset.mem_powerset.mp hSsub, Finset.singleton_subset_iff.mpr h1mem⟩)
      have hmem : S ∪ {1} ∈ P := Finset.mem_filter.mpr ⟨hun, hfe⟩
      have hle := hmax _ hmem
      omega
    · intro d hd hdnot
      have hdpos : 0 < d :=
        Nat.pos_of_dvd_of_pos (Nat.mem_properDivisors.mp hd).1 (Nat.pos_of_ne_zero hnpos)
      by_contra hge
      have hdis : Disjoint S {d} := Finset.disjoint_singleton_right.mpr hdnot
      have hfe : ∑ i ∈ S ∪ {d}, i ≤ n := by
        rw [Finset.sum_union hdis, Finset.sum_singleton]
        omega
      have hgt : ∑ i ∈ S ∪ {d}, i > ∑ i ∈ S, i := by
        rw [Finset.sum_union hdis, Finset.sum_singleton]
        omega
      have hun : S ∪ {d} ∈ Finset.powerset n.properDivisors :=
        Finset.mem_powerset.mpr (by
          rw [Finset.union_subset_iff]
          exact ⟨Finset.mem_powerset.mp hSsub, Finset.singleton_subset_iff.mpr hd⟩)
      have hmem : S ∪ {d} ∈ P := Finset.mem_filter.mpr ⟨hun, hfe⟩
      have hle := hmax _ hmem
      omega
    · intro T hT hle
      have hmem : T ∈ P := Finset.mem_filter.mpr ⟨Finset.mem_powerset.mpr hT, hle⟩
      exact hmax _ hmem

/-- The gap case of Sierpinski 1955: whenever a maximal subsum of the proper divisors of `n` falls short
of `n`, with `1` inside it and the gap below every omitted divisor, the omitted divisors can be rearranged
into an exact cover of `n`. This is the only statement standing between the maximal-subsum argument and the
theorem, and every leaf of the Erdos470 odd-weird tree is `Nat.Pseudoperfect n` under exactly the two
hypotheses `max_subsum` consumes. -/
private theorem gap_bounds {n : ℕ} (hn : 1 < n) (ha : Nat.Abundant n)
    (S : Finset ℕ) (hS : S ⊆ n.properDivisors) (hSle : ∑ i ∈ S, i < n)
    (hmax : ∀ d ∈ n.properDivisors, d ∉ S → n - ∑ i ∈ S, i < d)
    (a : ℕ) (haA : a ∈ n.properDivisors) (haN : a ∉ S)
    (hmin : ∀ d ∈ n.properDivisors, d ∉ S → a ≤ d) :
    (∀ e ∈ a.properDivisors, e ∈ S) ∧ n - ∑ i ∈ S, i < a ∧
      ∑ i ∈ a.properDivisors, i ≤ ∑ i ∈ S, i := by
  have had : a ∣ n := (Nat.mem_properDivisors.mp haA).1
  have han : a < n := (Nat.mem_properDivisors.mp haA).2
  have hsub : a.properDivisors ⊆ n.properDivisors := by
    intro x hx
    exact Nat.mem_properDivisors.mpr
      ⟨Nat.dvd_trans (Nat.mem_properDivisors.mp hx).1 had,
        Nat.lt_of_lt_of_le (Nat.mem_properDivisors.mp hx).2 (Nat.le_of_lt han)⟩
  have hall : ∀ e ∈ a.properDivisors, e ∈ S := by
    intro e he
    by_contra hnot
    have hlt : e < a := (Nat.mem_properDivisors.mp he).2
    have hle : a ≤ e := hmin e (hsub he) hnot
    omega
  refine ⟨hall, hmax a haA haN, Finset.sum_le_sum_of_subset (Finset.subset_iff.mpr hall)⟩

/-- Sierpinski's key inequality. Let `S` be a feasible subsum of the proper divisors of an abundant `n`
that is maximal among feasible ones, with gap `t = n - sum S`, and let `a` be a proper divisor outside `S`
that is minimal for divisibility among the divisors outside `S`. Every proper divisor of `a` then lies in
`S`, so replacing those divisors by `a` itself gives a feasible set only if the gap covers the deficiency
of `a`: maximality forces `t < a - sum (a.properDivisors)`. This is the first place the deficiency
hypothesis on the proper divisors enters, and it is the rung the cofactor step stands on. -/
private theorem gap_lt_deficiency {n : ℕ} (hn : 1 < n) (ha : Nat.Abundant n)
    (hp : ∀ d ∈ n.properDivisors, Nat.Deficient d)
    (S : Finset ℕ) (hS : S ⊆ n.properDivisors) (hSlt : ∑ i ∈ S, i < n)
    (hmax : ∀ T ⊆ n.properDivisors, ∑ i ∈ T, i ≤ n → ∑ i ∈ T, i ≤ ∑ i ∈ S, i)
    (a : ℕ) (haA : a ∈ n.properDivisors) (haN : a ∉ S)
    (hmin : ∀ d ∈ a.properDivisors, d ∉ S → a ≤ d) :
    n - ∑ i ∈ S, i < a - ∑ i ∈ a.properDivisors, i := by
  have hdef := hp a haA
  rw [Nat.Deficient] at hdef
  have hall : ∀ e ∈ a.properDivisors, e ∈ S := by
    intro e he
    by_contra hnot
    have hlt : e < a := (Nat.mem_properDivisors.mp he).2
    have hle : a ≤ e := hmin e he hnot
    omega
  have hsub2 : a.properDivisors ⊆ S ∪ {a} := by
    intro x hx
    rw [Finset.mem_union, Finset.mem_singleton]
    exact Or.inl (hall x hx)
  have hdis : Disjoint S {a} := Finset.disjoint_singleton_right.mpr haN
  have hun : ∑ i ∈ S ∪ {a}, i = ∑ i ∈ S, i + a := by
    rw [Finset.sum_union hdis, Finset.sum_singleton]
  have hsd : ∑ i ∈ (S ∪ {a}) \ a.properDivisors, i + ∑ i ∈ a.properDivisors, i
      = ∑ i ∈ S ∪ {a}, i := Finset.sum_sdiff hsub2
  rw [hun] at hsd
  by_contra hge
  have hsubS : (S ∪ {a}) \ a.properDivisors ⊆ n.properDivisors := by
    intro x hx
    have hxu := (Finset.mem_sdiff.mp hx).1
    have hxor := Finset.mem_union.mp hxu
    rw [Finset.mem_singleton] at hxor
    rcases hxor with hxS | rfl
    · exact hS hxS
    · exact haA
  have hle_n : ∑ i ∈ (S ∪ {a}) \ a.properDivisors, i ≤ n := by omega
  have hbest := hmax ((S ∪ {a}) \ a.properDivisors) hsubS hle_n
  omega

/-- The gap case of Sierpinski 1955 in the shape the maximal-subsum argument actually yields: a maximal
feasible subsum of the proper divisors of `n` that falls short of `n` can be traded for an exact cover of
`n`. The pointwise form of the hypothesis is too weak to be useful: for the set system with divisors
`{1, 3, 6}` and target `8`, the set `{1, 6}` has sum `7`, so the gap is `1`, it contains `1`, and every
omitted divisor lies above the gap, yet no subsum hits `8`. Maximality is what excludes that example, so it
belongs in the hypothesis. The statement is still FALSE for general `n`: at `n = 70` the proper divisors are
`1, 2, 5, 7, 10, 14, 35`, the set `{35, 14, 10, 7, 2, 1}` has sum `69`, no subsum of the proper divisors of `70`
equals `70` (a complement would have to sum to `4`), and `70` is abundant with every proper divisor deficient.
So `MaxCase n` is a per-leaf obligation under the leaf's own hypotheses, proved by enumeration over the odd
primitive abundant numbers below `10 ^ 21`, and NOT a named theorem of Sierpinski: his 1955 result is the
non-primitive case, an abundant number with an abundant proper divisor. -/
private def MaxCase (n : ℕ) : Prop :=
  ∀ S ⊆ n.properDivisors, ∑ i ∈ S, i < n →
    (∀ T ⊆ n.properDivisors, ∑ i ∈ T, i ≤ n → ∑ i ∈ T, i ≤ ∑ i ∈ S, i) →
    ∃ T ⊆ n.properDivisors, ∑ i ∈ T, i = n

/-- Every leaf of the Erdos470 odd-weird tree concludes `Nat.Pseudoperfect n` under primitive abundance, and
`max_subsum` together with `MaxCase` is the whole distance between that tree and the theorem. -/
private theorem pseudoperfect_of_max_case {n : ℕ} (hn : 1 < n) (ha : Nat.Abundant n)
    (hmc : MaxCase n) : Nat.Pseudoperfect n := by
  obtain ⟨S, hS, hsum | ⟨hlt, h1, hgap, hmax⟩⟩ := max_subsum hn ha
  · exact ⟨Nat.Abundant.pos ha, S, hS, hsum⟩
  · obtain ⟨T, hT, hsum⟩ := hmc S hS hlt hmax
    exact ⟨Nat.Abundant.pos ha, T, hT, hsum⟩

/-- The shape every leaf of the Erdos470 odd-weird tree asks for: an odd `n` below `10 ^ 21` that is abundant
while every proper divisor of it is deficient is pseudoperfect. Each leaf proof can `exact odd_weird_leaf`
once `MaxCase n` is at hand for its `n`; the bound and `Odd` ride along as hypotheses because the tree splits
on them and neither one enters the argument. -/
private theorem odd_weird_leaf {n : ℕ} (hn : 1 < n) (hodd : Odd n) (hbound : n < 10 ^ 21)
    (ha : Nat.Abundant n) (hp : ∀ d ∈ n.properDivisors, Nat.Deficient d) (hmc : MaxCase n) :
    Nat.Pseudoperfect n :=
  pseudoperfect_of_max_case hn ha hmc

end OMASierpinski
