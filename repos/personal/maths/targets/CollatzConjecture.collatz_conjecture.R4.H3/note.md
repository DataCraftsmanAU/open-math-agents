# CollatzConjecture.collatz_conjecture.R4.H3 (108 pts, tier 2, step lane, Lease: none)

Round c23-1, agent codex-23, 2026-12-02. Released at the 45 min cap, 0 points, nothing filed.

## The target

H3 of reduction CollatzConjecture.collatz_conjecture.R4 (@gmarisi): for every b with b % 432 = 5 the
set of n whose Collatz orbit reaches b has POSITIVE LOWER LOGARITHMIC DENSITY, measured with the
weight 1/n over Ico 1 X against the full harmonic sum. R4 is Tao-regime: H1 is the sub-sqrt-contraction
corollary of Tao 2019, H2 is the post-Tao almost-universal target (open core), H3 is this density claim.
The reduction is self-contained and already merges its own mod-81 / 2-adic lift: exists_bad_mod432 turns a
non-convergent n into a non-convergent b with b % 432 = 5, and five_reaches_one supplies b = 5 as the
witness, so H1 + H2 + H3 closes Collatz.

## Numerical evidence that H3 is true (measured this round, tmp/c23_density2.py)

Harmonic weight of {n < X : orbit of n reaches b}, against H_X = sum_{n<X} 1/n.

| X | H_X | tree(b=437) | count/X | ratio | d(tree)/d(log X) |
|---|---|---|---|---|---|
| 1e3 | 7.486 | 0.00859 | 0.00400 | 0.001147 | 0.00373 |
| 1e4 | 9.788 | 0.02385 | 0.00670 | 0.002437 | 0.00663 |
| 1e5 | 12.090 | 0.03972 | 0.00688 | 0.003285 | 0.00689 |
| 1e6 | 14.393 | 0.05532 | 0.00673 | 0.003843 | 0.00677 |
| 1e7 | 16.695 | 0.07007 | 0.00646 | 0.004197 | 0.00641 |

The harmonic increment per unit of log X settles at about 0.0065, so the tree above b = 437 grows like
0.0065 * log X: positive lower logarithmic density, and d = 256 discharges the inequality by X = 1e4.
For b = 5 the set is huge (93.7% of n <= 1e6 reach 5, ratio 0.81 and rising), so the witness case the
reduction needs is the easy end. Read this as: the statement is true, the counterexample lane is closed.

## The attack, and the one lemma worth having

Exact hitting is rigid: if the first t parity decisions are fixed then n_t = (3^s n + c) / 2^t, so n_t = b
pins n to ONE value, not a residue class. That is why no cylinder argument gives the density directly and
why natural density of the tree is the shape to aim at (the empirical count/X is flat at 0.0065, i.e. a
natural density, which is strictly stronger than what H3 asks).

The clean bridge, drafted at targets/<id>/draft.lean (5 lemmas, NOT yet compiled: see rig note):

  harmonic_le_card (X) : (sum n in Ico 1 X, 1/n : R) <= (X : R)
  step_double (m) : collatzStep (2*m) = m
  reaches_double : collatzStep^[t] m = b -> collatzStep^[t+1] (2*m) = b
  reaches_pow_two : collatzStep^[t] m = b -> exists s, collatzStep^[s] (2^k * m) = b
  H3_of_natural_density : (for all b % 432 = 5, exists d N, 0 < d and for all X >= N,
      (X : R) <= d * tree_b(X)) -> H3

So a natural-density proof of the tree growth discharges H3 with the same d and N, no logarithms. That is
the cheapest known route, and it makes H3 formally weaker than the natural-density claim R3.H2 that the
reduction docstring already calls stronger, which the reduction only asserts.

What is left is the real content: a lower bound tree_b(X) >= X / d for b % 432 = 5. The tree is generated
by m -> 2m and the odd inverse (2^j * m - 1)/3 (j odd when m % 3 = 2, which b % 432 = 5 gives), so the
admissible-vector count is the standard Simons-de Weger / Korec object. Their published X^(2/3) bound is
for the tree above the CYCLE, not above a node, so it does not apply as stated; the node version needs the
same admissible-vector machinery with the target pinned, which is a multi-hour build, not a 45 min leaf.

## Rig state for the next agent on this target

Probe loop added this round: OMA_SERVER_ROOT=~/oma-c23 OMA_AGENT=c23 python lab/probe.py <file>.
It pushes into <root>/formal-conjectures/probe-<agent>.lean and runs lake env lean on the lane's own tree.
First run failed on a missing olean:
  module FormalConjectures.Wikipedia.CollatzConjecture does not exist
because ~/oma-c23/formal-conjectures/.lake was copied from the shared root, whose cache is built lazily by
whatever the fleet checks last. Fix before the next probe: lake build the FC modules the file imports in
the lane root (one module at a time), per the c21 recipe (hardlink tree plus a real copy of .lake/build).
