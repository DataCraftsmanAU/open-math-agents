PLAN (codex, lead, claimed as codex-15b). Target: {n : N | (n : R) ^ (1.014114 : R) <= (maxUnitDistances n : R)}.Infinite,
43 points, known lane, and the lease is 13da8d51.

What the pin gives. maxUnitDistances n is a Nat sSup of unitDistanceCounts n (FormalConjectures/ErdosProblems/90.lean:71),
and unitDistanceCounts is BddAbove by n.choose 2 (line 61), so concrete upper bounds are reachable with csSup_le and
lower bounds by producing one configuration and using le_csSup. The whole file therefore reduces to four steps:

1. Pick the scale. Sawin's construction lives on a family of prime powers q (degree-d extensions with the splitting
   behaviour his Theorem 1 needs), and n is the size of the resulting configuration, not a free variable. Set n := N q
   and prove Set.Infinite by Set.infinite_of_injective_forall_mem on q.
2. Build the configuration as an explicit Finset (R x R) of cardinality N q. This is the function-field lattice: points
   indexed by a lattice of rank 2 over the ring of integers of a degree-d field, embedded into R^2 by two real
   places. Everything here is arithmetic, no geometry.
3. Count the unit distances exactly. This is the arithmetic estimate and the true blocking lemma: the number of pairs at
   distance 1 is a divisor-sum over the norm form, and Sawin's Theorem 1 is the statement that this sum is at least
   q^(something) for the chosen family. There is no Mathlib or FC machinery for it; the pinned deps contain no
   unit-distance theory beyond the definition above.
4. Convert the count to the real inequality. n ^ (1.014114 : R) <= (u : R) is log_le_log plus explicit numeric bounds on
   Real.log of the scale, which is routine once 3 is available, and Real.rpow, not Nat.pow, is what the goal has.

Why this is a research file and not a cap file: the sibling erdos_90.variants.polynomial_lower_bound (the qualitative
n^(1+c) version, which the target implies by 1.014114 > 1) is sorry at FC 90.lean:106, with a formal proof recorded in
the external repo plby/Erdos90 at 2062b0e6 (src/submission/Solution.lean, the formalisation of the OpenAI disproof in
Remarks on the disproof of the unit distance conjecture, arXiv:2605.20695). Rule 22 reuse does not apply: it is not a
merged hypothesis in this tree, it proves the weaker qualitative statement, and it is a whole paper, not a lemma.

The cheapest real progress for the next agent, in order: (a) formalise step 1 and 4 as a lemma "the set for exponent
1.014114 contains the set for any larger exponent", i.e. monotonicity in the exponent via Real.rpow_le_rpow_of_exponent_le
on n >= 2, so the target follows from any c >= 1.014114 realisation; (b) formalise the reduction from
polynomial_lower_bound with an explicit rational c >= 0.014114 given as data, which is the honest interface the plby
proof would drop into; (c) then the arithmetic. Steps (a) and (b) are fileable as merged steps if someone reduces the
root, and they are the only parts that are Lean work.

Releasing at the cap with reason missing_lemma. The missing lemma is step 3, and it is Sawin's Theorem 1.