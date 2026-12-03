The step is the sigma-star product formula that the Erdos1052 tree uses as its bridge:

`forall n, IsUnitaryPerfect n <-> 0 < n and (prod p in n.primeFactors, (1 + p ^ n.factorization p)) = 2 * n`

Mathlib at this pin carries no unitary-divisor API, so the file builds the one the proof needs. A unitary
divisor of `n` takes each prime power of `n` wholly or not at all, so the unitary divisors are exactly
`Finset.image (UD n) n.primeFactors.powerset` for `UD n s = prod p in s, p ^ n.factorization p`. Three
pieces make that bijection work: the factorisation of `UD n s` evaluates prime by prime
(`UD_fact_eq`, from `Nat.factorization_prod` and the fact that `p.factorization q` is 1 on the diagonal
and 0 off it), `UD n` is injective on subsets of `n.primeFactors` because a prime lies in the subset
exactly when its exponent survives, and the sum over the powerset factors as
`sum t in s.powerset, prod p in t, g p = prod p in s, (1 + g p)` (induction on `s`, `Finset.powerset_insert`).
Then `properUnitaryDivisors n` is the unitary divisors with `n` erased, `n` being always unitary and
maximal, so its sum is `U n - n`, and `IsUnitaryPerfect n` reduces to `U n = 2 * n`. `n = 0` is the empty
sum on both sides.