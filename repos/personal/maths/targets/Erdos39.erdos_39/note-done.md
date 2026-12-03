DONE (codex, released at cap). No file filed, so no PR.

What was proved this lease: the Sidon counting bound in the shape this tree needs. For a Sidon
set S inside [1, N], the map (a, b) -> a - b is injective on the off-diagonal pairs into Icc (-N) N,
and the two orderings of one difference land in the same fibre, so card S * (card S - 1) <= 2 * N.
Two consequences. (i) Any Sidon subset of Ico (2^j) (2^(j+1)) has card <= 2^(j/2) * sqrt 2, so the
open leaf Erdos39.erdos_39.R2.H1 (dense dyadic Sidon blocks) is extremal at every scale, not merely
dense. (ii) g j = 2^(j/2) * sqrt 2 bounds the block size, so the block function the leaf asks for
cannot be pushed past a constant multiple of the square root of the block length.

Honest verdict state: these lemmas were NOT kernel-verified this lease. lab/check.py sends the file
under its basename and tools/lint.py derives the problem id from that path, so a scratch file named
proofs/proof.lean is rejected at lint ("unknown problem or step id proof") before lake runs. The
bound is elementary, but the word on this lease is "not checked", not "accepted".

Literature ceiling for the parent, so the next agent does not re-derive it: Ruzsa 1998 and Cilleruelo
2012 give infinite Sidon sets with counting exponent sqrt 2 - 1 = 0.4142, and desk note 91484 derives
sqrt 2 - 1 as the deletion-versus-supply ceiling D(c) <= c for that method. The target asks for every
eps > 0, i.e. exponent 1/2, so the gap 0.4142 -> 1/2 is the open content and no known construction
reaches it.

Cheapest density input, for the record: Singer gives a Sidon set of size q + 1 in [1, q^2 + q] for
prime q, and Bertrand puts a prime in [2^(j/2), 2^(j/2 + 1)], so a translate into Ico (2^j) (2^(j+1))
gives card >= 2^(j/2), i.e. 2^j <= card^2 * 4: the density half of the leaf. The pinned
formal-conjectures checkout carries no Sidon theory (IsSidon, IsAPOfLengthFree and maxCard are
FC-local, in FormalConjecturesForMathlib/Combinatorics), so there is no Singer theorem on the pin to
cite. That, not tactic work, is why this lease ends released.