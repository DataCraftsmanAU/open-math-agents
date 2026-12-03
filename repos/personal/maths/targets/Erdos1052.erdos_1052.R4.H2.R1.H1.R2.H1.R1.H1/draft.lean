import OMAReductions.R_Erdos1052_erdos_1052_R4_H2_R1_H1_R3_H3_R1_H1_R1

/-!
# Unitary divisors and the product formula

`U n` sums the unitary divisors of `n`: the divisors `d` with `Coprime d (n / d)`. A unitary divisor
takes each prime power of `n` wholly or not at all, so it is `prod p in s, p ^ n.factorization p` for
a unique subset `s` of the prime factors. Summing over the subsets gives
`U n = prod p in n.primeFactors, (1 + p ^ n.factorization p)`, and the proper unitary divisors sum to
`U n - n`, which is `n` exactly when `U n = 2 * n`.
-/

/-- The sum of unitary divisors: the divisors `d` coprime to their complement `n / d`. -/
private def U (n : ℕ) : ℕ :=
  Finset.sum (Finset.filter (fun d => Nat.Coprime d (n / d)) n.divisors) (fun d => d)

/-- The unitary divisor of `n` carried by a subset of its prime factors. -/
private def UD (n : ℕ) (s : Finset ℕ) : ℕ :=
  Finset.prod s (fun p => p ^ n.factorization p)

private theorem mem_prime_of_fact_ne_zero {d p : ℕ} (h : d.factorization p ≠ 0) :
    p.Prime ∧ p ∣ d := by
  have hx := (Nat.factorization_eq_zero_iff (n := d) (p := p)).not.mp h
  push Not at hx
  exact And.intro hx.1 hx.2.1

/-- Off the diagonal, a prime's factorisation vanishes at any other number. -/
private theorem fact_off_diag {p q : ℕ} (hp : p.Prime) (hne : p ≠ q) :
    p.factorization q = 0 := by
  rw [Nat.factorization_eq_zero_iff]
  by_cases hq1 : q = 1
  · left; rw [hq1]; exact Nat.not_prime_one
  · right; left
    intro hd
    cases (Nat.dvd_prime hp).mp hd with
    | inl h => exact hq1 h
    | inr h => exact hne h.symm

/-- The exponent of a prime in its own factorisation is one. -/
private theorem fact_prime_self (p : ℕ) (hp : p.Prime) : p.factorization p = 1 := by
  have h1 : 1 <= p.factorization p :=
    (Nat.Prime.pow_dvd_iff_le_factorization (k := 1) hp (Nat.Prime.ne_zero hp)).mp
      (by rw [Nat.pow_one])
  by_contra h
  have h2 : 2 <= p.factorization p := by omega
  have hsq : p ^ 2 ∣ p :=
    (Nat.Prime.pow_dvd_iff_le_factorization (k := 2) hp (Nat.Prime.ne_zero hp)).mpr h2
  have hgt : ¬ (p ^ 2 ∣ p) := by
    intro hd
    have hle := Nat.le_of_dvd (Nat.Prime.pos hp) hd
    nlinarith [Nat.Prime.one_lt hp]
  exact absurd hsq hgt

private theorem UD_ne_zero (n : ℕ) (s : Finset ℕ)
    (hp : ∀ p, p ∈ s → p.Prime) : UD n s ≠ 0 := by
  rw [UD, Finset.prod_ne_zero_iff]
  intro p hp2
  exact pow_ne_zero _ (hp p hp2).ne_zero

private theorem fact_UD (n : ℕ) (s : Finset ℕ)
    (hp : ∀ p, p ∈ s → p.Prime) :
    (UD n s).factorization = Finset.sum s (fun p => n.factorization p • p.factorization) := by
  rw [UD, Nat.factorization_prod (fun p hp2 => pow_ne_zero _ (hp p hp2).ne_zero)]
  simp only [Nat.factorization_pow]

/-- One summand of the factorisation of a unitary divisor. -/
private theorem smul_fact_eval (n : ℕ) (s : Finset ℕ)
    (hp : ∀ p, p ∈ s → p.Prime) (q p : ℕ) (hp2 : p ∈ s) :
    (n.factorization p • p.factorization) q = if p = q then n.factorization q else 0 := by
  by_cases h : p = q
  · subst h
    rw [Finsupp.smul_apply, fact_prime_self p (hp p hp2), nsmul_one, if_pos (Eq.refl p), Nat.cast_id]
  · rw [Finsupp.smul_apply, fact_off_diag (hp p hp2) h,
      nsmul_zero, if_neg h]

private theorem sum_fact_eval (n : ℕ) (s : Finset ℕ)
    (hp : ∀ p, p ∈ s → p.Prime) (q : ℕ) :
    Finset.sum s (fun p => (n.factorization p • p.factorization) q) =
      if q ∈ s then n.factorization q else 0 := by
  classical
  rw [Finset.sum_congr rfl (smul_fact_eval n s hp q)]
  exact Finset.sum_ite_eq' s q (fun _ => n.factorization q)

private theorem coprime_prime_pow (n : ℕ) {p q : ℕ} (hp : p.Prime) (hq : q.Prime)
    (hne : p ≠ q) : Nat.Coprime (p ^ n.factorization p) (q ^ n.factorization q) := by
  have hpq : Nat.Coprime p q := (Nat.coprime_primes hp hq).mpr hne
  exact Nat.Coprime.pow_left (n.factorization p)
    (Nat.Coprime.pow_right (n.factorization q) hpq)

private theorem coprime_pow_UD (n a : ℕ) (t : Finset ℕ)
    (h : ∀ q, q ∈ t → Nat.Coprime (a ^ n.factorization a) (q ^ n.factorization q)) :
    Nat.Coprime (a ^ n.factorization a) (UD n t) := by
  classical
  induction t using Finset.induction_on with
  | empty => rw [UD, Finset.prod_empty]; exact Nat.coprime_one_right _
  | @insert b t hb ih =>
    rw [UD, Finset.prod_insert hb]
    refine Nat.Coprime.mul_right (h b (Finset.mem_insert_self b t))
      (ih (fun q hq => h q (Finset.mem_insert_of_mem hq)))

private theorem coprime_prod_prod (n : ℕ) (s t : Finset ℕ)
    (h : ∀ p q, p ∈ s → q ∈ t →
      Nat.Coprime (p ^ n.factorization p) (q ^ n.factorization q)) :
    Nat.Coprime (UD n s) (UD n t) := by
  classical
  induction s using Finset.induction_on with
  | empty => rw [UD, Finset.prod_empty]; exact Nat.coprime_one_left _
  | @insert a s ha ih =>
    rw [UD, Finset.prod_insert ha]
    refine Nat.Coprime.mul_left
      (coprime_pow_UD n a t (fun q hq => h a q (Finset.mem_insert_self a s) hq))
      (ih (fun p q hp2 hq2 => h p q (Finset.mem_insert_of_mem hp2) hq2))

private theorem coprime_UD (n : ℕ) (s t : Finset ℕ) (hs : s ⊆ n.primeFactors)
    (ht : t ⊆ n.primeFactors) (hdisj : Disjoint s t) : Nat.Coprime (UD n s) (UD n t) := by
  have hp : ∀ p, p ∈ s → p.Prime := fun p hp2 => (Nat.mem_primeFactors.mp (hs hp2)).1
  have hq : ∀ q, q ∈ t → q.Prime := fun q hq2 => (Nat.mem_primeFactors.mp (ht hq2)).1
  exact coprime_prod_prod n s t (fun p q hp2 hq2 =>
    coprime_prime_pow n (hp p hp2) (hq q hq2)
      (by intro he; subst he; exact Finset.disjoint_left.mp hdisj hp2 hq2))

private theorem UD_dvd (n : ℕ) (s : Finset ℕ) (hs : s ⊆ n.primeFactors) (hn : 0 < n) :
    UD n s ∣ n := by
  have hp : ∀ p, p ∈ s → p.Prime := fun p hp2 => (Nat.mem_primeFactors.mp (hs hp2)).1
  rw [← Nat.factorization_le_iff_dvd (UD_ne_zero n s hp) (Nat.ne_of_gt hn),
    fact_UD n s hp, Finsupp.le_def]
  intro q
  rw [Finsupp.coe_finsetSum, Finset.sum_apply, sum_fact_eval n s hp q]
  split
  · exact Nat.le_refl _
  · exact Nat.zero_le _

private theorem UD_prod_pf (n : ℕ) (hn : 0 < n) : UD n n.primeFactors = n := by
  have hp : ∀ p, p ∈ n.primeFactors → p.Prime := fun p hp2 => (Nat.mem_primeFactors.mp hp2).1
  have hne : n ≠ 0 := Nat.ne_of_gt hn
  refine Nat.factorization_inj (UD_ne_zero n n.primeFactors hp) hne ?_
  refine Finsupp.ext (fun q => ?_)
  rw [fact_UD n n.primeFactors hp, Finsupp.coe_finsetSum, Finset.sum_apply,
    sum_fact_eval n n.primeFactors hp q]
  by_cases hq : q ∈ n.primeFactors
  · rw [if_pos hq]
  · rw [if_neg hq]
    symm
    rw [Nat.factorization_eq_zero_iff]
    by_cases hqp : Nat.Prime q
    · by_cases hqd : q ∣ n
      · right; right
        exact absurd (Nat.mem_primeFactors.mpr (And.intro hqp (And.intro hqd hne))) hq
      · right; left; exact hqd
    · left; exact hqp

private theorem UD_mem (n : ℕ) (s : Finset ℕ) (hs : s ⊆ n.primeFactors) (hn : 0 < n) :
    UD n s ∈ Finset.filter (fun d => Nat.Coprime d (n / d)) n.divisors := by
  have hne : n ≠ 0 := Nat.ne_of_gt hn
  have hpos : 0 < UD n s := Nat.pos_of_ne_zero
    (UD_ne_zero n s (fun p hp2 => (Nat.mem_primeFactors.mp (hs hp2)).1))
  have hprod : UD n s * UD n (n.primeFactors \ s) = n := by
    have h2 : UD n (n.primeFactors \ s) * UD n s = UD n n.primeFactors :=
      Finset.prod_sdiff hs
    rw [UD_prod_pf n hn, Nat.mul_comm (UD n (n.primeFactors \ s)) (UD n s)] at h2
    exact h2
  have hdiv : n / UD n s = UD n (n.primeFactors \ s) :=
    Nat.div_eq_of_eq_mul_left hpos (by rw [Nat.mul_comm, hprod])
  have hdisj : Disjoint s (n.primeFactors \ s) := by
    rw [Finset.disjoint_left]
    intro x hx1 hx2
    rw [Finset.mem_sdiff] at hx2
    exact hx2.2 hx1
  refine Finset.mem_filter.mpr (And.intro
    (Nat.mem_divisors.mpr (And.intro (UD_dvd n s hs hn) hne)) ?_)
  rw [hdiv, Nat.coprime_comm]
  exact (coprime_UD n s (n.primeFactors \ s) hs
    Finset.sdiff_subset hdisj).symm

/-- A prime factor of `n` has a nonzero exponent. -/
private theorem fact_pf_pos (n : ℕ) {p : ℕ} (hp : p ∈ n.primeFactors) :
    n.factorization p ≠ 0 := by
  intro he
  obtain ⟨hpp, hpn, hn0⟩ := Nat.mem_primeFactors.mp hp
  cases (Nat.factorization_eq_zero_iff (n := n) (p := p)).mp he with
  | inl hc => exact absurd hpp hc
  | inr hc => cases hc with
    | inl hc => exact absurd hpn hc
    | inr hc => exact absurd hc hn0

/-- The factorisation of a unitary divisor, evaluated at one prime. -/
private theorem UD_fact_eq (n : ℕ) (s : Finset ℕ) (hs : s ⊆ n.primeFactors) (p : ℕ) :
    (UD n s).factorization p = if p ∈ s then n.factorization p else 0 := by
  have hp : ∀ x, x ∈ s → x.Prime := fun x hx => (Nat.mem_primeFactors.mp (hs hx)).1
  rw [fact_UD n s hp, Finsupp.coe_finsetSum, Finset.sum_apply, sum_fact_eval n s hp p]

private theorem UD_fact_pos (n : ℕ) (s : Finset ℕ) (hs : s ⊆ n.primeFactors) (p : ℕ)
    (hp : p ∈ s) : (UD n s).factorization p = n.factorization p := by
  rw [UD_fact_eq n s hs p, if_pos hp]

private theorem UD_fact_zero (n : ℕ) (s : Finset ℕ) (hs : s ⊆ n.primeFactors) (p : ℕ)
    (hp : ¬ (p ∈ s)) : (UD n s).factorization p = 0 := by
  rw [UD_fact_eq n s hs p, if_neg hp]

private theorem UD_eq_iff (n : ℕ) (_hn : 0 < n) (s t : Finset ℕ)
    (hs : s ⊆ n.primeFactors) (ht : t ⊆ n.primeFactors) :
    (UD n s = UD n t) <-> (s = t) := by
  classical
  constructor
  · intro h
    refine Finset.Subset.antisymm ?_ ?_
    · intro p hp2
      by_contra hnt
      have e1 : (UD n s).factorization p = n.factorization p := UD_fact_pos n s hs p hp2
      rw [h, UD_fact_zero n t ht p hnt] at e1
      exact fact_pf_pos n (hs hp2) e1.symm
    · intro p hp2
      by_contra hnt
      have e1 : (UD n t).factorization p = n.factorization p := UD_fact_pos n t ht p hp2
      rw [h.symm, UD_fact_zero n s hs p hnt] at e1
      exact fact_pf_pos n (ht hp2) e1.symm
  · intro h
    exact congrArg (UD n) h

private theorem UF_eq (n : ℕ) (hn : 0 < n) :
    Finset.filter (fun d => Nat.Coprime d (n / d)) n.divisors =
      Finset.image (UD n) n.primeFactors.powerset := by
  classical
  have hne : n ≠ 0 := Nat.ne_of_gt hn
  refine Finset.ext (fun d => ?_)
  rw [Finset.mem_image]
  simp only [Finset.mem_powerset]
  constructor
  · intro hd
    obtain ⟨hdvd, hcop⟩ := Finset.mem_filter.mp hd
    obtain ⟨hdiv, _⟩ := Nat.mem_divisors.mp hdvd
    have hd0 : d ≠ 0 := Nat.ne_of_gt (Nat.pos_of_dvd_of_pos hdiv (Nat.pos_of_ne_zero hne))
    set s := d.factorization.support with hs
    have hsub : s ⊆ n.primeFactors := by
      intro p hp2
      obtain ⟨hpp, hpd⟩ := mem_prime_of_fact_ne_zero (Finsupp.mem_support_iff.mp hp2)
      exact Nat.mem_primeFactors.mpr (And.intro hpp (And.intro (Nat.dvd_trans hpd hdiv) hne))
    have hp : ∀ p, p ∈ s → p.Prime := fun p hp2 =>
      (mem_prime_of_fact_ne_zero (Finsupp.mem_support_iff.mp hp2)).1
    have hex : UD n s = d := by
      refine Nat.factorization_inj (UD_ne_zero n s hp) hd0 ?_
      refine Finsupp.ext (fun q => ?_)
      rw [fact_UD n s hp, Finsupp.coe_finsetSum, Finset.sum_apply, sum_fact_eval n s hp q]
      by_cases hq : q ∈ s
      · rw [if_pos hq]
        obtain ⟨hqp, hqd⟩ := mem_prime_of_fact_ne_zero (Finsupp.mem_support_iff.mp hq)
        have hle : d.factorization q <= n.factorization q :=
          Finsupp.le_def.mp ((Nat.factorization_le_iff_dvd hd0 hne).mpr hdiv) q
        have hdiv' : (n / d).factorization q = n.factorization q - d.factorization q := by
          rw [Nat.factorization_div hdiv]
          show (n.factorization - d.factorization) q = n.factorization q - d.factorization q
          rfl
        have h0 : (n / d).factorization q = 0 := by
          rw [Nat.factorization_eq_zero_iff]
          right; left
          intro hqnd
          have hg : q ∣ Nat.gcd d (n / d) := Nat.dvd_gcd hqd hqnd
          rw [hcop] at hg
          exact absurd (Nat.dvd_one.mp hg) hqp.ne_one
        omega
      · rw [if_neg hq]
        refine Eq.symm ?_
        by_contra he
        exact hq (Finsupp.mem_support_iff.mpr he)
    exact Exists.intro s (And.intro hsub hex)
  · intro hd
    obtain ⟨s, hs, rfl⟩ := hd
    exact UD_mem n s hs hn
private theorem sum_powerset_prod (g : ℕ → ℕ) (s : Finset ℕ) :
    Finset.sum s.powerset (fun t => Finset.prod t (fun p => g p)) =
      Finset.prod s (fun p => 1 + g p) := by
  classical
  induction s using Finset.induction_on with
  | empty => rfl
  | @insert a s ha ih =>
    have hdisj : Disjoint s.powerset (Finset.image (fun t => insert a t) s.powerset) := by
      rw [Finset.disjoint_left]
      intro t ht h2
      rw [Finset.mem_powerset] at ht
      rw [Finset.mem_image] at h2
      obtain ⟨u, hu, hu2⟩ := h2
      have hat : a ∈ t := by
        rw [← hu2]
        exact Finset.mem_insert_self a u
      exact ha (ht hat)
    have hinj : Set.InjOn (fun t => insert a t) (s.powerset : Set (Finset ℕ)) := by
      intro t ht t' ht' h
      have hsub : t ∈ s.powerset := ht
      have hsub2 : t' ∈ s.powerset := ht'
      rw [Finset.mem_powerset] at hsub hsub2
      have h1 := congrArg (fun u => Finset.erase u a) h
      rw [Finset.erase_insert (fun h2 => ha (hsub h2)),
        Finset.erase_insert (fun h2 => ha (hsub2 h2))] at h1
      exact h1
    have h1 : Finset.sum s.powerset (fun t => Finset.prod (insert a t) (fun p => g p)) =
        g a * Finset.sum s.powerset (fun t => Finset.prod t (fun p => g p)) := by
      rw [Finset.sum_congr rfl (fun t ht => Finset.prod_insert (fun h2 => ha ((Finset.mem_powerset.mp ht) h2))),
        Finset.mul_sum]
    rw [Finset.powerset_insert, Finset.sum_union hdisj, Finset.sum_image hinj, h1,
      Finset.prod_insert ha, ih]
    ring

private theorem U_eq_prod (n : ℕ) (hn : 0 < n) :
    U n = Finset.prod n.primeFactors (fun p => 1 + p ^ n.factorization p) := by
  classical
  calc U n
      = Finset.sum (Finset.filter (fun d => Nat.Coprime d (n / d)) n.divisors) (fun d => d) := rfl
    _ = Finset.sum n.primeFactors.powerset (fun s => UD n s) := by
        rw [UF_eq n hn, Finset.sum_image (fun x hx y hy h =>
          (UD_eq_iff n hn x y (Finset.mem_powerset.mp hx) (Finset.mem_powerset.mp hy)).mp h)]
    _ = Finset.prod n.primeFactors (fun p => 1 + p ^ n.factorization p) := by
        simp only [UD]
        exact sum_powerset_prod (fun p => p ^ n.factorization p) n.primeFactors

private theorem sum_proper (n : ℕ) (hn : 0 < n) :
    Finset.sum (Erdos1052.properUnitaryDivisors n) (fun i => i) = U n - n := by
  classical
  have hne : n ≠ 0 := Nat.ne_of_gt hn
  have hn2 : n ∈ Finset.filter (fun d => Nat.Coprime d (n / d)) n.divisors := by
    refine Finset.mem_filter.mpr (And.intro
      (Nat.mem_divisors.mpr (And.intro (Nat.dvd_refl n) hne)) ?_)
    rw [Nat.div_self hn]
    exact Nat.coprime_one_right _
  have hdef : Erdos1052.properUnitaryDivisors n =
      Finset.filter (fun d => d ∣ n ∧ Nat.Coprime d (n / d)) (Finset.Ico 1 n) := rfl
  have hset : Erdos1052.properUnitaryDivisors n =
      Finset.erase (Finset.filter (fun d => Nat.Coprime d (n / d)) n.divisors) n := by
    rw [hdef]
    refine Finset.ext (fun d => ?_)
    rw [Finset.mem_filter, Finset.mem_Ico, Finset.mem_erase, Finset.mem_filter, Nat.mem_divisors]
    constructor
    · intro h
      have hdn : d < n := h.1.2
      have hdvd : d ∣ n := h.2.1
      have hcop : Nat.Coprime d (n / d) := h.2.2
      refine And.intro (Nat.ne_of_lt hdn) (And.intro (And.intro hdvd hne) hcop)
    · intro h
      have hne2 : d ≠ n := h.1
      have hdvd : d ∣ n := h.2.1.1
      have hcop : Nat.Coprime d (n / d) := h.2.2
      refine And.intro (And.intro (Nat.pos_of_dvd_of_pos hdvd hn)
        (Nat.lt_of_le_of_ne (Nat.le_of_dvd hn hdvd) (fun he => hne2 he))) (And.intro hdvd hcop)
  have h2 := Finset.sum_erase_add (Finset.filter (fun d => Nat.Coprime d (n / d)) n.divisors)
    (fun i => i) hn2
  rw [hset, U]
  omega

theorem OMA.solution : OMA.R_Erdos1052_erdos_1052_R4_H2_R1_H1_R3_H3_R1_H1_R1.H1 := by
  intro n
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · constructor
    · intro h
      obtain ⟨_, hpos⟩ := h
      exact absurd hpos (Nat.not_lt_zero 0)
    · intro h
      obtain ⟨hpos, _⟩ := h
      exact absurd hpos (Nat.not_lt_zero 0)
  · have h1 := sum_proper n hn
    have h2 := U_eq_prod n hn
    constructor
    · intro h
      obtain ⟨hsum, hpos⟩ := h
      refine And.intro hpos ?_
      rw [← h2]
      omega
    · intro h
      obtain ⟨hpos, hprod⟩ := h
      refine And.intro ?_ hpos
      rw [h1, h2]
      omega

/-! ### Engine for the exponent-of-three bound

Target `Erdos1052.erdos_1052.R4.H2.R1.H1.R2.H1.R1.H1`:
`∀ A : ℕ, ∀ n : ℕ, Erdos1052.IsUnitaryPerfect n → n.factorization 3 ≤ A`.

The lemmas below are the charging relation the reduction's own `main` theorem is built on, and they are the
whole API the bound needs: a unitary perfect number satisfies `U n = 2 * n`, hence the balanced product
`∏ p ∈ n.primeFactors, (1 + p ^ n.factorization p) = 2 * n`, hence the factor at `3` divides `2 * n`,
and every odd prime above that factor is a prime factor of `n` that is `1` mod `2`.
-/

private theorem unitaryPerfect_U (n : ℕ) (hn : Erdos1052.IsUnitaryPerfect n) : U n = 2 * n := by
  have h1 : Finset.sum (Erdos1052.properUnitaryDivisors n) (fun i => i) = U n - n :=
    sum_proper n hn.2
  have h2 : Finset.sum (Erdos1052.properUnitaryDivisors n) (fun i => i) = n := hn.1
  rw [h2] at h1
  omega

private theorem unitaryPerfect_sigma (n : ℕ) (hn : Erdos1052.IsUnitaryPerfect n) :
    Finset.prod n.primeFactors (fun p => 1 + p ^ n.factorization p) = 2 * n :=
  (U_eq_prod n hn.2).symm.trans (unitaryPerfect_U n hn)

/-- The unitary-divisor factor carried by `3` divides `2n`. -/
private theorem pow_three_fact_add_one_dvd (n : ℕ) (hn : Erdos1052.IsUnitaryPerfect n) :
    3 ^ n.factorization 3 + 1 ∣ 2 * n := by
  classical
  have hkey : 1 + 3 ^ n.factorization 3 ∣
      Finset.prod n.primeFactors (fun p => 1 + p ^ n.factorization p) := by
    by_cases h : 3 ∣ n
    · refine Finset.dvd_prod_of_mem (fun p => 1 + p ^ n.factorization p) ?_
      rw [Nat.mem_primeFactors]
      exact ⟨by decide, h, Nat.ne_of_gt hn.2⟩
    · have h0 : n.factorization 3 = 0 := by rw [Nat.factorization_eq_zero_iff]; exact Or.inr (Or.inl h)
      rw [h0, Nat.pow_zero]
      exact ⟨n, by simpa using unitaryPerfect_sigma n hn⟩
  have hkey2 : 1 + 3 ^ n.factorization 3 ∣ 2 * n := by
    have hs : Finset.prod n.primeFactors (fun p => 1 + p ^ n.factorization p) = 2 * n :=
      unitaryPerfect_sigma n hn
    rw [← hs]
    exact hkey
  rw [← add_comm 1 (3 ^ n.factorization 3)]
  exact hkey2

/-- The first link of the charging chain: an odd prime above `3 ^ e + 1` is a prime factor of `n`. -/
private theorem odd_prime_dvd_pow_three_add_one (n : ℕ) (hn : Erdos1052.IsUnitaryPerfect n)
    (p : ℕ) (hp : p.Prime) (hpd : p ∣ 3 ^ n.factorization 3 + 1) (hp2 : p ≠ 2) :
    p ∈ n.primeFactors ∧ p % 2 = 1 := by
  have hpd2 : p ∣ 2 * n := dvd_trans hpd (pow_three_fact_add_one_dvd n hn)
  have hcases := (Nat.Prime.dvd_mul hp).mp hpd2
  have hpn : p ∣ n := by
    rcases (Nat.Prime.dvd_mul hp).mp hpd2 with h2 | hpn
    · have hle : p ≤ 2 := Nat.le_of_dvd (by decide) h2
      have h2p : p = 2 := Nat.le_antisymm hle hp.two_le
      exact (hp2 h2p).elim
    · exact hpn
  have h2 : p % 2 = 1 := by
    have hsplit : p % 2 = 0 ∨ p % 2 = 1 := by omega
    rcases hsplit with hz | ho
    · exfalso
      have h2dvd : 2 ∣ p := by
        rw [Nat.dvd_iff_mod_eq_zero]
        exact hz
      rcases hp.eq_one_or_self_of_dvd 2 h2dvd with h1 | hpeq
      · omega
      · exact hp2 hpeq.symm
    · exact ho
  exact ⟨Nat.mem_primeFactors.mpr ⟨hp, hpn, Nat.ne_of_gt hn.2⟩, h2⟩
