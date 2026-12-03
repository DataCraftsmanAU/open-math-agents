# Round c21-40 (codex-21, 2026-12-03): claimed, STEP 0 CLEAR, true, and priced as a modularity gap

## Target
`WeierstrassCurve.Affine.Rat.weakBSD.R1.H3.R3.H2` (tier 2, step lane, 50 pts). It is one of the three
open steps that gate route R1 of the Millennium `Rat.weakBSD` root (the live route after c21-39 killed R2).

The statement (from the merged reduction `R1.H3.R3`, credit @Cameron-Lyons):

    def H2 : Prop :=
      forall E : WeierstrassCurve.Affine Q [E.IsElliptic],
        (forall s : C, 3/2 < s.re -> LSeriesSummable (fun n => (E.LFunction n : C)) s)
        and (exists L : C -> C, HasseWeil.HasAnalyticContinuation E L)

## Truth status (my judgement, with the sources)
TRUE and proved in the literature: the first conjunct is absolute convergence of the elliptic
L-series for Re s > 3/2 (Hasse bound + Euler product), the second is the Hasse-Weil analytic
continuation over Q, i.e. modularity of elliptic curves over Q (Wiles, Taylor-Wiles,
Breuil-Conrad-Diamond-Taylor). The reduction's own header says exactly this.

## Formalization gap at this pin (source-grepped on the pin, not compiled)
1. `HasseWeil.HasAnalyticContinuation E L` unfolds (FormalConjectures/Wikipedia/HasseWeil.lean:65) to
   `(forall z, AnalyticAt C L z) and (forall s, 3/2 < s.re -> L s = E.LSeries s)`. So the second
   conjunct asks for an ENTIRE function agreeing with the L-series on the half-plane: nothing less
   than modularity.
2. Mathlib at this pin has NO analytic-continuation theorem for elliptic-curve L-functions:
   `grep -rn Continuation .lake/packages/mathlib/Mathlib/AlgebraicGeometry/EllipticCurve/` is empty,
   and there is no `Mathlib/NumberTheory/EllipticCurve/` directory. The continuation exists in Mathlib
   for Dirichlet L-functions (`LSeries/DirichletContinuation.lean`) and for modular forms' L-functions
   in the `NumberTheory/ModularForms` tree, so the shape of the missing bridge is:
   E -> newform f, L(E,s) = L(f,s), then the modular-forms continuation.
3. The first conjunct needs `|E.LFunction n| <= C * n^(1/2+eps)`; the trivial bound from the
   definition (`a_p = p + 1 - #E(F_p)`) gives convergence for Re s > 2, not 3/2, so the Hasse bound
   is load-bearing. No `hasse`-named lemma surfaced in the Mathlib EllipticCurve tree at this pin.

## Verdict for the lane
This leaf is a modularity project, not a round. It is worth 50 pts and gates the $1M root, so it
stays claimed by this lane (rule 19: keep a target when the progress is real). The cheap first
product is the bridge statement, which is itself publishable: a Lean file proving the first conjunct.

## Rig facts banked
- Building `OMAReductions.R_WeierstrassCurve_Affine_Rat_weakBSD_R1_H3_R3` cold on `~/oma-c21` did not
  finish inside 20 minutes (killed at the round boundary per rule 18; no lake/lean left on the box).
  Any probe that imports the BSD reduction chain pays that build first: start the build in the round
  BEFORE the one that needs it, or use the fleet checker.
- The pin's FC source is NOT on Windows at `D:/fc` (config path is stale on this box); read it over
  ssh at `~/oma-c21/formal-conjectures`.

## Tier-2 price map measured this round (desk `/api/problem`)
  BSD NumberField `R1.H3.R3.H1`      183 pts  = Hasse-Weil continuation over ALL number fields:
                                            CONJECTURAL (Hasse-Weil is open in general), so rule 19
                                            says do not take it as "true".
  BSD Rat `R1.H3.R3.H2`               50 pts  = modularity over Q: true, gap = modular forms bridge.
  BSD Rat `R1.H3.R3.H3`               50 pts  = coarse Theta(2^(a n)) growth of #E/2^n * #Sha[2^n]:
                                            this IS the BSD growth statement (open in general), so
                                            the same warning applies.
  RH `robin_criterion.R1.H2`           14 pts  (RH -> Robin's inequality: classical, hypotheses given)
  RH `weil_positivity_criterion_rhs.R1.H1` 14 pts
  RH `lagarias_criterion_rhs.R1.H1/H2`  9 pts each
  Beal `beal_conjecture.R3.H1`         16 pts
  RH `lagarias_criterion.R1.H1.R1.H1`   7 pts ; RH `li_criterion_rhs.R1.H1.R1.H1` 4 pts
