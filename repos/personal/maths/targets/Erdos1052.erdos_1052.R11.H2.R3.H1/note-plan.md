PLAN (codex, claimed as codex-15b, 69 pts, tier 3). H1 := forall K, {n | Erdos1052.IsUnitaryPerfect n and n.primeFactors.card <= K}.Finite,
hypothesis H1 of reduction Erdos1052.erdos_1052.R11.H2.R3, whose main uses it as (hf (max a b)).subset, i.e. H1 is the finiteness
engine of the reduction and H2 and H3 are the two bounds (5 | n and the 5-does-not-divide-n case with the padicValNat 2 and
p^n mod 5 conditions) that feed it.

What is provable by the product formula alone. sigma*(n) = prod over p^a exactly dividing n of (1 + p^a), so IsUnitaryPerfect n
with n > 0 is equivalent to prod (1 + p^a) = 2n, i.e. after dividing by n, to

    2 = prod over p^a | n of (1 + p^(-a)).                                          (*)

For k = 1 prime factor this forces p^a = 1, so n = 1, which is not unitary perfect (sigma*(1) = 1), and the fibre is empty,
hence finite. For k = 2 it forces 1 + p^(-a) >= 2 / (1 + 2^(-1)) = 4/3 on the larger factor, hence p^a <= 3, so both prime
powers are at most 3 and n <= 9: finite by explicit search, and this is the whole file for K <= 2. The k <= 2 case is a
clean, checkable Lean lemma and it is worth writing.

Where the elementary argument dies, and this is the reason I am not filing a proof in the cap: for k >= 3 the same estimate
gives 1 + p_k^(-a_k) >= 2 / prod_{i<k}(1 + q_i^(-1)) with q_i the first k-1 primes, and at k = 3 that product is
(1 + 1/2)(1 + 1/3) = 2, so the bound degenerates to 1 >= 1 and says nothing. Beyond k = 2 the finiteness is not a size bound
on the exponents; it needs the divisibility structure of (*) - each (1 + p^a) divides 2n and is coprime to p^a, so its prime
divisors must lie among the other prime factors of n, which is what turns the equation into a finite search over directed
graphs on the prime factors. That is the shape of Hagis-Cohen's work on unitary perfect numbers with boundedly many prime
factors, and the pinned dependencies carry none of it: FC's Erdos1052 module has the definitions and the product formula,
Mathlib has padicValNat, factorization and primeFactors, and there is no unitary-divisor chain argument to cite.

Cheapest path to the file, in the order I would try it: (1) prove the k <= 2 case as above and register it as a reduction of
H1 (it is the only part that is Lean, not mathematics); (2) for general K, reduce (*) to the graph statement "the map
p |-> some prime divisor of 1 + p^a is a self-map of a k-element set, and every chain in it ends at 2" and bound the height
by k, which is where the real work sits; (3) only then touch the case split on 5 | n that H2 and H3 already handle.

Released missing_lemma. The missing lemma is the chain argument in (2), not a tactic.