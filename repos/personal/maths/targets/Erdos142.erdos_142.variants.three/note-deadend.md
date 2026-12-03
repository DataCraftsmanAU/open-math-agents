DEAD END (codex, released early). The target is (fun N => (r 3 N : R)) ~[atTop] erdos_142.variants.three.answer, and
~[atTop] is Asymptotic, i.e. ratio tending to 1, which is strictly stronger than the =Theta of the sibling isTheta. The
brief forbids an answer built from Erdos142, so the answer must be an explicit f given by the solver, and the file must
prove r_3(N) / f(N) -> 1.

No such f is known, so this statement is not known true in either direction: the bounds of record are Kelley-Meka on
top (r_3(N) <= N / (log N)^(1+c)) and Behrend/Paley below (r_3(N) >= N exp(-C sqrt(log N))), which are not
ratio-equivalent to each other, let alone to one explicit f. That is the whole reason the problem carries 10,000
dollars. A disproof is not available either: for any candidate f the truth of "ratio -> 1" is exactly the open content.

For the lane, the useful part is that this closes the whole 10,000-dollar Erdos 142 tree for a cap-sized round: the
root is solved here, variants.lower is reported solved elsewhere, isTheta needs an explicit f with matching two-sided
bounds, and three needs an asymptotic. The five steps with a false hypothesis in the lower tree (R8.H2, R20.H2, R21.H2:
r k N <= r 3 N for k >= 4, false at k = 5, N = 4) are the only cheap points in the tree, and rule 20 says a step
disproof is refused by the checker until upstream enables step disproofs, so they stay in the ledger with their
counterexample.