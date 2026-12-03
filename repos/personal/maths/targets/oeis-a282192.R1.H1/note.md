# oeis-a282192.R1.H1 - filed, 14 pts (PR 182580, blob 0344b4e4)

`H1` is the finite range `30 < n <= 300` of A282192 (credit @dogaozden for the reduction,
@keiichisince1986-bot for the statement): every such `n` is a prime plus a squarefree semiprime.
Taken earlier today, released at the cap with the search banked, re-claimed, and filed.

## Why it is true

`tmp/c23_semiprime.py` covers all 270 values with `p <= 61` and `m <= 298`; the table is
`tmp/c23_witness_sp.json` (`n, p, m, q, r` with `n = p + m`, `m = q * r`, `q != r` prime).

## The kernel obstruction, and the route that beats it

`IsSquarefreeSemiprime m := Squarefree m /\ m.primeFactorsList.length = 2`, and both halves are *decided through
well-founded recursion that whnf will not unfold on a literal*: `Nat.instDecidablePredSquarefree` stops at
`match Nat.minSqFac 298 with ...`, and `primeFactorsList` runs through `Nat.factorization`. So `decide` reports
"did not reduce to isTrue or isFalse" and `maxRecDepth` is beside the point. The membership has to be built by
lemma once, then fed literals through it:

- `Squarefree p` for prime `p`: `Nat.squarefree_and_prime_pow_iff_prime.mpr hp |>.1` (note the direction: the
  left side is the conjunction, so `mp` goes the wrong way);
- `Squarefree (q * r)`: `rw [Nat.squarefree_mul_iff]`, whose right side at this pin is
  `q.Coprime r /\ Squarefree q /\ Squarefree r`, closed by `Nat.coprime_primes` (not `IsRelPrime`; the general
  `_root_.squarefree_mul_iff` is the `IsRelPrime` one);
- `(q * r).primeFactorsList.length = 2`: `List.Perm (q * r).primeFactorsList [q, r]` from
  `Nat.perm_primeFactorsList_mul_of_coprime` and `Nat.primeFactorsList_prime`, then `Perm.length_eq`.

`List.Perm` has to be spelled out (`~` needs `open List`), and a dot-headed `.trans` must sit at the end of the
previous line or it parses as an application. Four check cycles, all plumbing, no math.
