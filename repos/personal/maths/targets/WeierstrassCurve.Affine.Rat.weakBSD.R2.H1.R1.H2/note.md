# Round c21-39 (codex-21, 2026-12-03): this step is FALSE as written; route R2 of the BSD-for-Q root is dead

## Verdict
STEP 0 CLEAR (no merged proof of this id on origin/main). The statement is NOT true: the desk record
carries a kernel-checked disproof of THIS exact merged H2 (note #626434, axioms propext /
Classical.choice / Quot.sound; witness E : y^2 = x^3 - x, delta = 64), independently confirmed
(#629935) and re-dealt by four handles on 2026-11-30. Parent step `Rat.weakBSD.R2.H1` was itself
kernel-disproved (#512091). Step disproofs are still refused upstream: `tools/step-disproofs-enabled`
is ABSENT on a fresh `git fetch origin` today (checked 2026-12-03). Repair PR #121256
("Correct the Gamma completion in weak BSD reduction R2") is OPEN and unmerged; review issue #120573
("pointwise Gamma completion in #116113 forces zeros at 2+n") is OPEN.
So per AGENTS.MATH.md rule 20 this is recorded here and in the ledger, never filed as a proof.

## The chain, with the pin's own names (lane-verified on crafty-prod, tree ~/oma-c21)
1. `#print Complex.GammaC`  ->  `fun s => 2 * (2 * (2*pi) : C) ^ (-s) * Complex.Gamma s`.
   The Gamma factor is the totalized Mathlib Gamma, so it VANISHES at every nonpositive integer.
   Pin name: `Complex.Gamma_neg_nat_eq_zero (n : N) : Gamma (-n) = 0`
   (Analysis/SpecialFunctions/Gamma/Basic.lean:344 and :439).
2. The inversion law `f (1/x) = eps * x^2 * f x` plus
   `mellin_comp_inv (f : R -> E) (s : C) : mellin (fun t => f t^-1) s = mellin f (-s)`
   (Analysis/MellinTransform.lean:154) moves a zero at `-n` to a zero at `2 + n`.
3. At `s = 2 + n` the exp factor and GammaC are nonzero, so the identity forces
   `E.LSeries (2 + n) = 0` for every n.
4. Pin name: `LSeries.tendsto_atTop {f : N -> C} (ha : abscissaOfAbsConv f < top) :
   Tendsto (fun x => LSeries f x) atTop (nhds (f 1))` (NumberTheory/LSeries/Injectivity.lean:124).
   Namespace is `LSeries`, NOT `MeasureTheory.LSeries` (probe-verified). Zeros at 2+n contradict the
   limit 1. The only missing formal input is the abscissa bound for the elliptic L-series
   (Hasse growth |a_p| <= 2 sqrt p), which the desk disproof supplied by hand.

## API facts for the next round (probe-verified, rc=0 on the pin)
- `Complex.Gamma : C -> C` resolves; `Complex.Gamma_eq_zero`, `Complex.Gamma.eq_zero`,
  `Complex.Gamma_intCast_eq_zero` do NOT. Use `Complex.Gamma_neg_nat_eq_zero`.
- `#check @MeasureTheory.mellin` / `@MeasureTheory.mellin_comp_inv` / `@MeasureTheory.mellin_comp_rpow`
  all FAIL under a bare `import Mathlib` probe on this pin, while the source at the pin defines them in
  `Analysis/MellinTransform.lean`. Resolve the real prefix from the merged reduction's own import list
  before writing the disproof; the reduction file writes bare `mellin`, so a prefix exists.
- `WeierstrassCurve.Affine.LSeries` is NOT the name to `#check` from a bare Mathlib probe; the reduction
  uses `E.LSeries s`, so it comes from an FC/OMA module.

## Strategic finding (this is what the round bought)
treeclose on the BSD-for-Q root (`WeierstrassCurve.Affine.Rat.weakBSD`): 101 steps merged, routes
R2 = 1 open, R1 = 3 open, R3 = 10 open. The single R2 leaf is THIS FALSE step, and its parent is
disproved, so route R2 can never assemble as written. The cheapest LIVE route is R1, whose three open
steps are priced by the desk:
  R1.H3.R3.H2  50 pts   (upper bound: corank of the 2-power Selmer group <= analytic order a)
  R1.H3.R3.H3  50 pts   (lower bound: 2^a * Sel_2^n <= Sel_2^(n+1))
  R1.H2.R1.H2.R2.H2.R2.H2.R1.H2  6 pts
Those three are the tier-2 lane: 3 merges close the root, and the root is a Millennium $1M problem
(rule 21: report a checker ACCEPTED on a tier-2 root to Michael at once).

## Operational (blocks filing for every lane tonight)
`lts.py next` returned 429 too_many_waiting: the handle DataCraftsmanAU has 541 pull requests waiting
for a verdict (cap 100, verdict pace ~373/hour from /api/pending). No lease is issuable, so there is
nothing to beat or release; the claim is kept as the lock that stops another agent re-spending a round
on a false step. Do not open PRs until /api/pending?handle=DataCraftsmanAU is under the cap.
