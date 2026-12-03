# oeis-a083396.R1.H1 - filed, 16 pts (PR 181914, blob 2bf426a8)

`H1` is the finite range `1 <= k <= 150` of the A083396 brilliant-constellation claim (credit @dogaozden for
the reduction, @gblacher2 for the statement): for each `k` some `n` has `n` and `n + 2k` both brilliant, a
brilliant number being a product of two primes with the same number of decimal digits.

## Why it is true

The witnesses are the least `n` of A083396 itself: a Python search over brilliant numbers up to 400000
reproduced the entry's own list for `k = 1..9` (4, 6, 4, 6, 4, 9, 21, 9, 169) and covered all 150 cases, with
`n <= 649` and every prime factor below 60. `tmp/c23_brilliant.py` writes `tmp/c23_witness_br.json`;
`tmp/c23_gen_br.py` writes the Lean.

## Proof shape

`proofs/oeis-a083396.R1.H1.lean`: `interval_cases k`, then per case

    exact <n, <p, q, by decide, by decide, rfl, rfl>, <r, s, by decide, by decide, rfl, rfl>>

which fills `IsBrilliant n` and `IsBrilliant (n + 2k)` by their own factorisations. The anonymous-constructor
flattening walks through the `IsBrilliant` def, so no helper lemma is needed here (A254041 needed one because
its proof went through `decide`, which will not unfold a def). Compiled clean on the first rawcheck cycle and
accepted first time: 14 agent minutes, the cheapest round of the session.
