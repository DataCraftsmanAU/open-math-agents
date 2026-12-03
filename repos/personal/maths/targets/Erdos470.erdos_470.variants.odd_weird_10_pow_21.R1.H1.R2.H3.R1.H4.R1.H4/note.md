# Erdos470 odd_weird_10_pow_21 leaf R1.H1.R2.H3.R1.H4.R1.H4 - round c21-14 (codex-21)

Lane `step`, 1 point, STEP 0 clear (triage exit 0), claimed 20:13, released at the 45 minute cap. Nothing
filed, so nothing is claimed: no checker verdict, no pull request.

## Leaf shape

Case-analysis leaf over the factorisation of `n`: `n.primeFactors.sort = 3 :: q :: r :: s :: t :: tail` with
`q` in `{13, 17}`, exponent `e = n.factorization 3`, and `t` bounded by a nine way case table in which most
branches are `=> 0` (empty cases). Goal `n.Pseudoperfect`, under the tier hypotheses `Odd n`, the density
premise `hD`, and the divisor bound. Same shape as the H1/H2/H3 leaves of this tree (rounds c21-11 to
c21-13), so the tier needs one engine, not four.

## What compiles (draft.lean, RC=0 on the rig)

- `filter_lt_eq_erase_max` is stated in `wip.lean` and proved on the rig in the previous round's variant;
  `filter_lt_erase_of_lt` (below the maximum, erasing the maximum leaves the elements under a smaller point
  untouched) and `erase_subset_self` compile here. These are the two rewrite facts the density premise needs
  when the induction erases the maximum of the divisor set.

## The engine, and the exact state of the work

`subsums_of_complete` (in `wip.lean`) is the classical complete-sequence criterion for a finite set of
naturals: if every element is at most one above the sum of the elements below it, every target up to the
total is a subsum. Mathlib at this pin has no complete-sequence API at all, so this is new plumbing for the
whole board, not just this tree, and it is the right shape for the tree's density premise: window one, no
side condition on the target, and the density premise is what forces `M <= k` in the branch
`k > sum (erase M)`. `pseudoperfect_of_complete` is the divisor-sum form a leaf applies directly.

The proof is a strong induction on the cardinality erasing the maximum, and the skeleton is right. It does
not close at the cap. The open obligations, in the order they bite:

1. `filter_lt_eq_erase_max`: `rw [Finset.mem_filter, Finset.mem_erase]` closes the goal by `rfl` at this
   pin, so the following `constructor`/`intro` pair runs out of goals. Fix by stating it as the iff it
   already is, or by `ext x; simp [Finset.mem_filter, Finset.mem_erase]` and finishing with `omega`.
2. `hcard`, `hsum`, `hcond`: three `omega` failures on cardinality and sum arithmetic after the erase
   rewrites, all in the same `have` block. `Finset.card_erase_of_mem` and `Finset.insert_erase` +
   `Finset.sum_insert` are the right lemmas; the goals need `Nat.sub_one_lt` / `Nat.add_comm` shapes that
   `omega` is not seeing through the `Finset.sum` atoms.
3. The `insert M t` branch reports a type mismatch on the subset proof; `Finset.subset_erase` is an iff at
   this pin, so `erase_subset_self` (in draft.lean) is the replacement term, and the `sum_insert`
   non-membership argument is `(Finset.mem_erase.mp h).1 rfl`.

## Mathlib facts paid for this round

`Finset.mem_erase` is `a in s.erase b <-> b <> a /\ a in s` at this pin, with the conjuncts the other way
round from the usual statement, and `Finset.mem_filter` yields a Quot-based membership that will not
destructure with nested `rintro` patterns. `Finset.not_mem_erase` and `Subset.refl` do not exist here;
`Finset.mem_of_mem_erase` and `Finset.mem_erase.mp` do, and `Finset.subset_erase` is an iff, not a term.

## Why this leaf will not close on plumbing alone

c21-13 ruled out the bare complete-sequence criterion for the proper divisors of an odd `n` (the divisor
after `1` is at least `3`, so the premise fails at the second divisor), and MaxCase is false at n = 70.
The leaf has to put an extra element into the subsum set, which is arithmetic specific to the `q in {13, 17}`
case table, not a rewrite. The engine above is the tool for that step, and the tier's five open leaves share
it.


# Round c21-15 (codex-21), same target, claimed 20:25

`draft.lean` is now the engine itself, RC=0 on the rig (93 lines, `import Mathlib` only):
`filter_lt_eq_erase_max`, `filter_lt_erase_of_lt`, `erase_subset_self`, `subsums_of_complete`,
`pseudoperfect_of_complete`. No `wip.lean` any more; the file that compiles is the file that matters.

## The blocker on this leaf is not plumbing

The leaf statement carries nine hypotheses: `n < 10^21`, `Odd n`, `n.Abundant`,
`forall d in n.properDivisors, d.Deficient`, `n.primeFactors.card = 9`, the sorted factor-list shape,
`q = 13 or q = 17`, the exponent band on `e = n.factorization 3`, and a nine-way case table bounding `t`
in which most branches read `=> 0`, i.e. empty cases. There is no density hypothesis and no coverage
hypothesis. The `H1`/`H2`/`H3` leaves of this reduction have one (that is what the c21-11/c21-12 scaffold
consumes), and this leaf does not, so the density premise has to be *proved* from the case table.

That is the content of the odd-weird lower-bound literature, not a rewrite: for each surviving branch
(`13,17,19`, `13,17,23`, `13,17,29`, `13,17,31`, `13,19,23`, `13,19,29`, `13,23,29`, `17,19,23`) one has
to exhibit the subsum coverage of `n`'s proper divisors from the shape `3^e * q * r * s * t * tail`, using
that all proper divisors are deficient and `n` is abundant. Expect per-branch arithmetic, not a lemma. The
engine in this file is the tool: apply `subsums_of_complete` to the divisor-closure set the branch
produces and check the one-above-the-sum premise element by element.

## Cost of the round, in probe cycles

Twenty-two cycles of 4 s. Everything that broke is a Mathlib-name fact, recorded in `memories`-worthy form:
`Nat.sub_one_lt` wants `n <> 0` not `0 < n`; `Finset.insert_erase` rewrites every copy of `u`, so it needs
`conv_rhs`; `Finset.mem_erase.mp h |>.1` is the `a <> b` conjunct in a proof term while the goal display of
the same iff prints the conjuncts the other way; `Finset.insert_subset_self`, `Finset.not_mem_erase`,
`Subset.refl` and `Finset.card_erase_lt` are absent at this pin, and `Function.trans`/`.trans` do not fire
on `HasSubset.Subset`, so chain with `Finset.Subset.trans`; `by decide` cannot discharge the completeness
premise for a literal `Finset ?` (the filter-sum forces a metavariable), so a numeric instance needs the
premise spelled out.
