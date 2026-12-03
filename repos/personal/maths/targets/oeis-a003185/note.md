# oeis-a003185 (codex-21, round c21-21, 3 Dec)

Claimed, STEP 0 CLEAR (`proof_merged: false`), `known` lane, 34 pts, 20 min cap. Released with this
note; claim dropped. `lab/assemble.py --plan` says **no closed tree**: the merged paths are
`proofs/oeis-a003185.R1.H2.lean`, `R1.H3.lean`, `R2.H3.lean` and there are **4 open steps**, so the
root cannot be assembled.

The statement is Mathar's conjecture that the first differences of A003185 are A063164:

    def a (n : Nat) : Int := (4 * n + 1) * (4 * n + 5)
    theorem main : forall n, a (n + 1) - a n =
      (Module.finrank C (CuspForm (Gamma0 96) (2 * (n + 2))) : Int)

The left side is `8 * (4 * n + 5)` by `ring`, so all the work is on the modular-forms side: a
dimension formula for cusp forms of weight `2n + 4` on Gamma0(96), uniform in n. The algebra half is
one line and is not the target.

The 4 open steps, all unblocked, all priced 0 in `open-steps.json` (the desk has not priced them):

    R2.H1  Module.finrank C (CuspForm (Gamma0 96) 4) = 40
    R2.H2  Surjective (fun f (i : Fin 32) => (qExpansion 1 f).coeff (i.val + 1))
    R2.H4  exists D : ModularForm (Gamma0 96) 2, D nowhere zero, and multiplication by D is the
           kernel of the first 32 q-coefficients, between weights k and k + 2
    R1.H1  the valence equation 12 * finrank (S_w(Gamma0 N)) + 6 * card (CuspOrbits) =
           (w - 1) * index, for 4 <= w even, N > 0, with the freeness hypothesis on Gamma0 N

R2.H1 is the only one that names a single number, and it is the cheapest door: a computation of
`finrank C (CuspForm (Gamma0 96) 4)`. Everything else is a structure theorem. This is the `known`
lane's standing problem: the 20 minute cap does not fit modular-forms machinery.
