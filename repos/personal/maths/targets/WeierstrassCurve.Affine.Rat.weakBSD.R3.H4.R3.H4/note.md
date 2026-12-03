DONE: checker verdict on H4. The statement is true, it is a published theorem, and it is a library gap, not a tactic gap.

Reading check (Lean statement against the informal claim). E.LFunction n is the n-th Dirichlet coefficient a_n of the elliptic L-series, so the premise (qExpansion 1 f).coeff n = E.LFunction n is the modularity coefficient identity, the same one H2 of this reduction asks for. It is not an L-value, so there is no mistranslation. The two derivative premises are the Taylor criterion for ord_{s=1} L(f,s) = n with n >= 2; the completed and the Hecke L-function have the same order at s = 1 for weight 2 because the Gamma factor is holomorphic and nonzero there, so the reading is stable under that choice. Module.finrank Z E.Point is rk E(Q): Mordell-Weil (Point.fg) makes E.Point a f.g. abelian group, so finrank is the rank and not 0.

Truth. Analytic rank at most Mordell-Weil rank over Q is Skinner-Urban (Invent. Math. 2014) at good ordinary primes, extended to every elliptic curve over Q by Klagsbrun-Maderan-Staffans (Algebra Number Theory 2016) via cyclic descent. H4 is that inequality, so no counterexample exists. The sibling H3 is Kolyvagin's direction, also true, also open on this board.

Non-vacuity. The premises are satisfiable: modularity supplies f at N = conductor(E), and a rank 2 curve (37a1, analytic rank 2) makes the n = 2 case live. This is a real inequality, not an implication with an unsatisfiable hypothesis.

Why it cannot close inside a 45 minute cap. The proof needs H2 (modularity, unmerged here), the functional equation, and Kolyvagin system / Iwasawa main conjecture machinery. Mathlib has CuspForm, ModularForm.L and Mordell-Weil finiteness, and no Euler systems.

Merged state read from origin/main: of this reduction only R3.H4.R3.H1 (absolute convergence on Re s > 3/2) is merged. H2, H3 and H4 are open, so the parent R3.H4 needs three more deep results. Releasing too_hard.