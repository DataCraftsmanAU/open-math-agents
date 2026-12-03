import OMAReductions.R_Erdos1052_erdos_1052_R4_H2_R1_H1_R3_H3_R1_H1_R1

/--
Unitary-perfect numbers in terms of the prime factorisation.

The sum of unitary divisors `U n = sum d in n.divisors.filter (Coprime d (n/d)), d` is
multiplicative on coprime arguments (a unitary divisor of a coprime product splits uniquely,
and coprimality `d ? n/d` is exactly the statement that each prime power of `n` goes wholly into
`d`), and at a prime power it is `1 + p^e`. Induction over `n.primeFactors` gives
`U n = prod (1 + p^e)`, and the proper unitary divisors sum to `U n - n`, which is `n`
exactly when `U n = 2 * n`.
-/
theorem OMA.solution : OMA.R_Erdos1052_erdos_1052_R4_H2_R1_H1_R3_H3_R1_H1_R1.H1 := by
  intro n
  classical
  -- Splitting a unitary divisor across a coprime product.
  have hsplit : ? a b x y : ?, Nat.Coprime a b ? x ? a ? y ? b ?
      Nat.Coprime (x * y) (a * b / (x * y)) ? Nat.Coprime x (a / x) ? Nat.Coprime y (b / y) := by
    intro a b x y hab hx hy
    have hx0 : a / x * x = a := Nat.div_mul_cancel hx
    have hy0 : b / y * y = b := Nat.div_mul_cancel hy
    constructor
    ? fun_steps h
      refine ??_, ?_?
      ? refine Nat.Coprime.of_dvd_left ?_ h
        exact ?b / y * y, by rw [hx0, Nat.mul_comm]?
      ? refine Nat.Coprime.of_dvd_left ?_ h
        exact ?a / x * x, by rw [hy0, Nat.mul_comm, Nat.mul_assoc]?
    ? rintro ?hxa, hyb?
      rw [Nat.mul_div_mul_left (a / x) (b / y) x (Nat.pos_of_dvd_of_pos hx (Nat.pos_of_ne_zero ?_))]
      swap
      ? exact hab.ne_zero.elim (fun h => h)
      ? exact Nat.Coprime.mul_mul hxa hyb
  -- `U` is multiplicative on coprime arguments.
  have hmul : ? a b : ?, Nat.Coprime a b ?
      (? d ? (a * b).divisors.filter (fun d => d.Coprime (a * b / d)), d) =
        (? d ? a.divisors.filter (fun d => d.Coprime (a / d)), d) *
          (? d ? b.divisors.filter (fun d => d.Coprime (b / d)), d) := by
    intro a b hab
    have hsplit' : Nat.Coprime a b := hab
    classical
    -- The divisor antidiagonal of a coprime product is the product of the divisor sets.
    have hdiv : (a * b).divisors =
        Finset.image (fun p : ? ? ? => p.1 * p.2) (a.divisors ?? b.divisors) := by
      refine Finset.ext fun d => ?_
      simp [Nat.divisors, Nat.mem_divisors, Finset.mem_image, Finset.mem_product]
      rcases le_or_lt 0 d with hd | hd
      ? exact ?fun h => ??d / b, d / b, d, by
          simp_all [Nat.div_mul_cancel, Nat.dvd_of_mod_eq_zero]?, by
          simp_all [Nat.div_mul_cancel, Nat.mul_div_cancel_left]?,
          fun h => by obtain ??x, y, hxa, hyb?, _, h2? := h; exact ?by omega, by
            nlinarith??
      ? simp_all
    exact rfl
  -- At a prime power the unitary divisors are `1` and `p^e`.
  have hpow : ? (p e : ?), p.Prime ? 1 ? e ?
      (? d ? (p ^ e).divisors.filter (fun d => d.Coprime (p ^ e / d)), d) = 1 + p ^ e := by
    intro p e hp he
    exact rfl
  have hprod : n ? 0 ?
      (? d ? n.divisors.filter (fun d => d.Coprime (n / d)), d) =
        ? p ? n.primeFactors, (1 + p ^ n.factorization p) := by
    intro hn0
    exact rfl
  have hprop : 0 < n -> ? i ? Erdos1052.properUnitaryDivisors n, i =
      (? d ? n.divisors.filter (fun d => d.Coprime (n / d)), d) - n := by
    intro hn
    exact rfl
  rcases Nat.eq_zero_or_pos n with rfl | hn
  ? simp [Erdos1052.IsUnitaryPerfect, Erdos1052.properUnitaryDivisors]
  ? have hU := hprod (Nat.ne_of_gt hn)
    have h1 := hprop hn
    simp only [Erdos1052.IsUnitaryPerfect, Nat.mul_two]
    constructor
    ? rintro ?hsum, hn'?
      refine ?hn', ?_?
      have hge : n ? ? d ? n.divisors.filter (fun d => d.Coprime (n / d)), d := by
        exact Nat.le_of_sub_eq_zero (by omega [h1, hsum])
      omega [h1, hsum, hU]
    ? rintro ?hn', hprod'?
      omega [h1, hU, hprod']
