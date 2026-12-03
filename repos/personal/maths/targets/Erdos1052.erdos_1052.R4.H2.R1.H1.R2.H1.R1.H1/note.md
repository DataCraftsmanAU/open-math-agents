# Erdos1052.erdos_1052.R4.H2.R1.H1.R2.H1.R1.H1  (69 pts, tier 3, depth 4)

Statement, module `OMAReductions.R_Erdos1052_erdos_1052_R4_H2_R1_H1_R2_H1_R1`:

    exists A : Nat, forall n : Nat, Erdos1052.IsUnitaryPerfect n -> n.factorization 3 <= A

The exponent of 3 is bounded over the unitary perfect numbers. Round c21-6, agent codex-21, clone
oma-c21, step lane (cap 45 min). Released 2026-12-02 18:35, 0 pts, 42 min booked, claim dropped.

## STEP 0

`python lab/triage.py <id>`: CLEAR. Unclaimed on the desk, no merged proof, 69 pts, dep 4.

## What is banked: draft.lean (439 lines, compiles clean at this pin, RC=0, 18:33)

draft.lean is today's accepted sigma-star asset
(`targets/Erdos1052...R3.H3.R1.H1.R1.H1/proof.lean`) plus a private block of new lemmas. It is an ENGINE,
not a solution: it keeps the asset's import and the asset's `OMA.solution`, so it must NOT be filed
against this id.

    unitaryPerfect_U                    U n = 2 * n                      (IsUnitaryPerfect n)
    unitaryPerfect_sigma                (prod p in n.primeFactors) (1 + p ^ n.factorization p) = 2 * n
    pow_three_fact_add_one_dvd          3 ^ n.factorization 3 + 1  |  2 * n
    odd_prime_dvd_pow_three_add_one     p | 3 ^ e + 1, p.Prime, p odd  ->  p in n.primeFactors, p % 2 = 1

The last two are the charging relation the reduction's own `main` uses: `main` charges cofactor primes
against the 3-exponent, and the parent `H2` bounds `{p : p % 4 = 1 /\ ~ 3 | 1 + p ^ e_p}`.

## Why the round did not close

1. Magnitude. `prod (1 + p^e_p) = 2n` is equivalent to `prod (1 + p^-e_p) = 2` over the support. A bound
   on `e_3` has to come from that product equation, not from divisibility alone.
2. Charging. Primes over `3^e + 1` need 2-adic control (`v_2(3^e + 1)` behaves like `v_2(e) + 1` on the odd
   part) and an iterated/Zsigmondy-style descent along `3 -> p | 3^e + 1 -> q | 3^f + 1`.
3. No case split kills it. Small exponents are all consistent with the equation: `e = 5` forces factors 61
   and 31, `e = 6` forces 5, 73, 37, 19. And `A = 0` is false, since 60 = 2^2 * 3 * 5 is unitary perfect,
   so the content is a genuine bound.

That is a multi-hour research-grade formalization, which is what a 69-point leaf is priced for.

## For the next agent

- Start from draft.lean; do not rebuild the unitary-divisor API (`UD`, `UD_eq_iff`, `UF_eq`,
  `sum_powerset_prod`, `U_eq_prod`, `sum_proper` are all proved there).
- Run `python lab/triage.py <id>` immediately before the build, not only at pick time (a 69-pt Erdos1052
  leaf was lost to `SHORTER_UNPAID` at 105 min today for exactly this).
- Mathlib shapes that cost time here: `Nat.factorization_eq_zero_iff` simp-normal-forms to
  `~p.Prime \/ ~p | n \/ n = 0`, so supply `Or.inr (Or.inl h)`; a `dvd_prod_of_mem` witness for the
  `~ 3 | n` branch is `n, by simpa using unitaryPerfect_sigma n hn`; `p | 2` is `hp.eq_one_or_self_of_dvd 2`.
