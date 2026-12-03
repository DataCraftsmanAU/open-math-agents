# oeis-a240712.R1.H1 - filed, 11 pts (PR 182258, blob 28c7f715)

`H1` is the finite range `4 < n <= 300` of the A240712 conjecture (credit @dogaozden for the reduction,
@cjchaffin for the statement): every such `2n` is an unordered sum of two A240710 terms, the primes `p` for
which at least one of `p +/- 6`, `p +/- 12` is prime.

## Why it is true

`tmp/c23_a240712.py` enumerates A240710 below 700 (120 terms, starting 5, 7, 11, 13, 17, ...: 2 and 3 are
excluded, matching the entry) and covers all 296 values of `n`, choosing the pair closest to `n` so the
largest prime the kernel has to test is 331. `tmp/c23_gen_a24.py` writes the Lean.

## Proof shape

`proofs/oeis-a240712.R1.H1.lean`: `interval_cases n` on the two bounds, then per case

    exact <p, q, a24 (by decide), a24 (by decide), by decide, rfl>

with `private lemma a24 {p : Nat} (h : p.Prime && ... ) : IsA240710 p := h`, the defeq bridge that the opaque
membership def forces (see `targets/oeis-a254041.R1.H1/note.md` for the full cost list). `set_option
maxRecDepth 100000 in` covers the primality search past ~220.

The two lost cycles here were a tooling slip, not mathematics: the sentinel table maps `!A!` to the
for-all sign, so a helper written `a24 !A!p : !N!` decodes to a quantifier in binder position and the parser
fails. Implicit binders take plain ASCII braces, `{p : !N!}`.
