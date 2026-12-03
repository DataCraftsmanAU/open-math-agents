import OMAReductions.R_oeis_a099120_R1_H2_R1

-- Step oeis-a099120.R1.H2.R1.H1: hypothesis H1 of reduction oeis-a099120.R1.H2.R1
-- Upstream: reductions/oeis-a099120.R1.H2.R1.lean, namespace OMA.R_oeis_a099120_R1_H2_R1
-- Credit: @DataCraftsmanAU

open BigOperators Finset

open OMA.S_oeis_a099120
open OMA.R_oeis_a099120_R1

/-- The valuation of a prime in a nonzero number is positive exactly when the prime divides it. -/
lemma valuation_pos_of_dvd {n p : ℕ} (hp : p.Prime) (hn : n ≠ 0) (hdvd : p ∣ n) :
    0 < n.factorization p := by
  obtain hne : n.factorization p ≠ 0 := by
    intro h
    rw [Nat.factorization_eq_zero_iff n p] at h
    tauto
  omega

/-- A prime divides itself exactly once. -/
lemma valuation_self {p : ℕ} (hp : p.Prime) : p.factorization p = 1 := by
  obtain hpos : 0 < p.factorization p := valuation_pos_of_dvd hp hp.ne_zero (dvd_refl p)
  obtain hlt : p.factorization p < 2 := by
    by_contra! h
    obtain hle : p ^ 2 ≤ p :=
      Nat.le_of_dvd hp.pos ((Nat.Prime.pow_dvd_iff_le_factorization hp hp.ne_zero).mpr h)
    have hsq : p * p ≤ p := by simpa [pow_two] using hle
    have h2p : 2 ≤ p := hp.two_le
    nlinarith
  omega

/-- The prime carrying the divisibility jump at `m`. Going from `(m-1)!` to `m!` multiplies by `m`
alone, so a prime whose valuation in `n` is not already covered by `(m-1)!` must divide `m`. It
divides `n` at least twice unless it is `m` itself. -/
lemma exists_prime_jump {n m : ℕ} (hn : 1 ≤ n) (hm : 1 ≤ m)
    (hdiv : n ∣ m.factorial) (hnot : ¬ n ∣ (m - 1).factorial) :
    ∃ p, p.Prime ∧ p ∣ n ∧ p ∣ m ∧ (p = m ∨ (p < m ∧ p * p ∣ n)) := by
  obtain hn0 : n ≠ 0 := by omega
  obtain hm0 : m ≠ 0 := by omega
  obtain hf0 : (m - 1).factorial ≠ 0 := Nat.ne_of_gt (Nat.factorial_pos _)
  obtain hf1 : m.factorial ≠ 0 := Nat.ne_of_gt (Nat.factorial_pos _)
  -- Some prime has its valuation in n strictly above its valuation in (m-1)!.
  obtain ⟨p, hp, hval⟩ : ∃ p, p.Prime ∧ ((m - 1).factorial).factorization p < n.factorization p := by
    by_contra! h
    apply hnot
    refine (Nat.factorization_le_iff_dvd hn0 hf0).mp ?_
    intro q
    by_cases hqp : q.Prime
    · exact h q hqp
    · have hz1 : ((m - 1).factorial).factorization q = 0 :=
        (Nat.factorization_eq_zero_iff ((m - 1).factorial) q).mpr (Or.inl hqp)
      have hz2 : n.factorization q = 0 :=
        (Nat.factorization_eq_zero_iff n q).mpr (Or.inl hqp)
      rw [hz1, hz2]
  obtain hnp : n.factorization p ≤ m.factorial.factorization p :=
    (Nat.factorization_le_iff_dvd hn0 hf1).mpr hdiv p
  obtain hfac : m.factorial = m * (m - 1).factorial := by
    rcases Nat.eq_zero_or_pos m with hz | hpos
    · omega
    · rw [← Nat.sub_add_cancel hpos, Nat.factorial_succ, Nat.sub_add_cancel hpos]
  rw [hfac, Nat.factorization_mul hm0 hf0, Finsupp.add_apply] at hnp
  obtain hdvd_m : p ∣ m := by
    by_contra hnd
    have hz : m.factorization p = 0 :=
      (Nat.factorization_eq_zero_iff m p).mpr (Or.inr (Or.inl hnd))
    omega
  obtain hdvd_n : p ∣ n := by
    by_contra hnd
    have hz : n.factorization p = 0 :=
      (Nat.factorization_eq_zero_iff n p).mpr (Or.inr (Or.inl hnd))
    omega
  obtain hdvd_fact_iff : p ∣ (m - 1).factorial ↔ p ≤ m - 1 := Nat.Prime.dvd_factorial hp
  refine ⟨p, hp, hdvd_n, hdvd_m, ?_⟩
  by_cases h2 : 2 ≤ n.factorization p
  · refine Or.inr ⟨?_, ?_⟩
    · refine Nat.lt_of_not_ge ?_
      intro hge
      obtain hle : p ≤ m := Nat.le_of_dvd (by omega) hdvd_m
      have hpm : p = m := by omega
      rw [← hpm] at hval hnp
      have hz : ((p - 1).factorial).factorization p = 0 := by
        rw [Nat.factorization_eq_zero_iff ((p - 1).factorial) p, Nat.Prime.dvd_factorial hp]
        refine Or.inr (Or.inl ?_)
        have h2p : 2 ≤ p := hp.two_le
        omega
      rw [hz, add_zero, valuation_self hp] at hnp
      omega
    · rw [← pow_two]
      exact (Nat.Prime.pow_dvd_iff_le_factorization hp hn0).mpr h2
  · obtain hlt1 : n.factorization p < 2 := Nat.lt_of_not_ge h2
    obtain hpos : 0 < n.factorization p := valuation_pos_of_dvd hp hn0 hdvd_n
    obtain hz : ((m - 1).factorial).factorization p = 0 := by omega
    obtain hnotdvd : ¬ p ∣ (m - 1).factorial := by
      intro hd
      obtain hpos2 : 0 < ((m - 1).factorial).factorization p := valuation_pos_of_dvd hp hf0 hd
      omega
    obtain hnpge : ¬ p ≤ m - 1 := fun h => hnotdvd (hdvd_fact_iff.mpr h)
    obtain hle : p ≤ m := Nat.le_of_dvd (by omega) hdvd_m
    refine Or.inl ?_
    omega

/-- An odd composite `k` divides `(k-1)!`, so its Kempner value falls strictly below `k`. -/
lemma dvd_pred_factorial_of_odd_composite {k : ℕ} (hk1 : 1 ≤ k) (ho : Odd k) (hkp : ¬ k.Prime) :
    k ∣ (k - 1).factorial := by
  by_cases hk1' : k = 1
  · subst hk1'
    exact Nat.one_dvd _
  obtain hk2 : 2 ≤ k := by omega
  obtain ⟨a, b, hab, ha2, hb2, hable⟩ : ∃ a b, k = a * b ∧ 2 ≤ a ∧ 2 ≤ b ∧ a ≤ b := by
    obtain ⟨a, had, ha2', haN⟩ := Nat.exists_dvd_of_not_prime2 hk2 hkp
    have hb : k = a * (k / a) := by
      rw [Nat.mul_comm, Nat.div_mul_cancel had]
    have hb2 : 2 ≤ k / a := by
      nlinarith
    rcases Nat.le_total a (k / a) with h | h
    · exact ⟨a, k / a, hb, ha2', hb2, h⟩
    · refine ⟨k / a, a, ?_, hb2, ha2', h⟩
      calc k = a * (k / a) := hb
        _ = (k / a) * a := Nat.mul_comm _ _
  rcases Nat.lt_or_ge a b with hlt | hge
  · -- a < b: a*b divides a!*b!, which divides (a+b)!, and a + b stays below k - 1.
    obtain hprod : a * b ≥ a + b + 1 := by nlinarith
    obtain hsum : a + b ≤ k - 1 := by omega
    obtain hdvd : a * b ∣ (k - 1).factorial := by
      refine dvd_trans (Nat.mul_dvd_mul (Nat.dvd_factorial (by omega) (Nat.le_refl a))
        (Nat.dvd_factorial (by omega) (Nat.le_refl b))) ?_
      exact dvd_trans (Nat.factorial_mul_factorial_dvd_factorial_add a b)
        (Nat.factorial_dvd_factorial hsum)
    exact hab.symm ▸ hdvd
  · -- a = b: k = a^2, oddness forces a >= 3, so 2a <= k - 1 and a^2 divides (2a)!.
    obtain hab' : a = b := by omega
    obtain ha3 : 3 ≤ a := by
      by_contra! h
      obtain ⟨t, ht⟩ := ho
      have ha2eq : a = 2 := by omega
      have hk4'' : k = 4 := by nlinarith
      omega
    obtain hk4 : k = a * a := by nlinarith
    obtain h2a : 2 * a ≤ k - 1 := by
      have hprod : a * a ≥ 2 * a + 1 := by nlinarith
      omega
    obtain hdvd : a * a ∣ (k - 1).factorial := by
      refine dvd_trans (Nat.mul_dvd_mul (Nat.dvd_factorial (by omega) (Nat.le_refl a))
        (Nat.dvd_factorial (by omega) (Nat.le_refl a))) ?_
      exact dvd_trans (Nat.factorial_mul_factorial_dvd_factorial_add a a)
        (Nat.factorial_dvd_factorial (by omega : a + a <= k - 1))
    exact hk4.symm ▸ hdvd

/-- H1 of the reduction of the odd case of Tutescu's conjecture: equal Kempner values force a
squared prime on each side, and their product divides the common value. -/
theorem OMA.solution : OMA.R_oeis_a099120_R1_H2_R1.H1 := by
  intro k hk1 ho hkp hk1p heq
  set m := kempner k with hm_def
  obtain hmeq : kempner (k + 1) = m := heq.symm
  obtain hm1 : 1 ≤ m := (kempner_spec hk1).1
  obtain hkm : k ∣ m.factorial := (kempner_spec hk1).2
  obtain hkm1 : k + 1 ∣ m.factorial := by
    rw [← hmeq]
    exact (kempner_spec (by omega)).2
  obtain hm2 : 2 ≤ m := by
    by_contra! h
    have hme : m = 1 := by omega
    rw [hme] at hkm
    obtain hkm' : k ∣ 1 := by simpa using hkm
    have hk1' : k = 1 := Nat.le_antisymm (Nat.le_of_dvd (by norm_num) hkm') hk1
    subst hk1'
    exact hk1p (by decide)
  obtain hkn : ¬ k ∣ (m - 1).factorial := by
    intro hd
    obtain h := kempner_le (by omega : 1 ≤ m - 1) hd
    omega
  obtain hk1n : ¬ k + 1 ∣ (m - 1).factorial := by
    intro hd
    obtain h := kempner_le (by omega : 1 ≤ m - 1) hd
    rw [hmeq] at h
    omega
  obtain ⟨p, hp, hpk, hpm, hpcase⟩ := exists_prime_jump (n := k) (m := m) hk1 hm1 hkm hkn
  obtain ⟨q, hq, hqk1, hqm, hqcase⟩ :=
    exists_prime_jump (n := k + 1) (m := m) (by omega) hm1 hkm1 hk1n
  -- Neither prime can be m itself: then m is prime, both divide m, so they are equal, and they
  -- divide both k and k + 1, hence 1.
  obtain ⟨hplt, hp2⟩ : p < m ∧ p * p ∣ k := by
    rcases hpcase with hpf | h
    · exfalso
      obtain hqm' : q ∣ p := by rw [hpf]; exact hqm
      obtain hpeq : q = p := (Nat.Prime.eq_one_or_self_of_dvd hp q hqm').resolve_left hq.ne_one
      obtain hdvd1 : q ∣ 1 := by
        have hd := Nat.dvd_sub hqk1 (hpeq ▸ hpk)
        rwa [Nat.add_sub_cancel_left] at hd
      exact absurd (Nat.eq_one_of_dvd_one hdvd1) hq.ne_one
    · exact h
  obtain ⟨hqlt, hq2⟩ : q < m ∧ q * q ∣ k + 1 := by
    rcases hqcase with hqf | h
    · exfalso
      obtain hpm' : p ∣ q := by rw [hqf]; exact hpm
      obtain hpeq : p = q := (Nat.Prime.eq_one_or_self_of_dvd hq p hpm').resolve_left hp.ne_one
      obtain hdvd1 : p ∣ 1 := by
        have hd := Nat.dvd_sub (hpeq ▸ hqk1) hpk
        rwa [Nat.add_sub_cancel_left] at hd
      exact absurd (Nat.eq_one_of_dvd_one hdvd1) hp.ne_one
    · exact h
  obtain hpq : p ≠ q := by
    intro he
    subst he
    obtain hdvd1 : p ∣ 1 := by
      have hd := Nat.dvd_sub hqk1 hpk
      rwa [Nat.add_sub_cancel_left] at hd
    exact absurd (Nat.eq_one_of_dvd_one hdvd1) hp.ne_one
  obtain hcop : p.Coprime q := (Nat.Prime.coprime_iff_not_dvd hp).mpr
    (fun hd => hpq ((Nat.Prime.eq_one_or_self_of_dvd hq p hd).resolve_left hp.ne_one))
  obtain hkge2 : 2 ≤ k := by
    by_contra! h
    have hk1' : k = 1 := by omega
    subst hk1'
    exact hk1p (by decide)
  obtain hkemp : kempner k < k := by
    obtain h := kempner_le (by omega : 1 ≤ k - 1) (dvd_pred_factorial_of_odd_composite hk1 ho hkp)
    omega
  exact ⟨p, q, hp, hq, hp2, hq2, Nat.Coprime.mul_dvd_of_dvd_of_dvd hcop hpm hqm, hkemp⟩
