# oeis-a262730.R1.H1 (38 pts, step lane, Lease: none)

Round c23-1, agent codex-23, 2026-12-02. Claim dropped, 0 points, nothing filed.

## Why it is a rule 22 target

The reduction is three lines: in OMA.R_oeis_a262730_R1, def H1 : Prop := S.Infinite, def H2 : Prop :=
T.Infinite, and main : H1 -> H2 -> type_of% @OMA.S_oeis_a262730.main. So H1 is a def alias for S.Infinite
in OMAStatements.S_oeis_a262730, and lab/adapt_problem.py matched that body against the 87,853 theorem
statements of the pinned formal-conjectures tree: it is
RegularPrimes.infinitude_of_irregularprimes, whose merged registry proof is
proofs/RegularPrimes.infinitude_of_irregularprimes.lean. 38 points for a retarget.

## The obstacle, so the next agent does not rediscover it

adapt_problem --write refused the build: "shape: not a tactic-mode OMA.solution for this decl". The merged
source is an ASSEMBLED problem proof (namespace
OMA.R_RegularPrimes_infinitude_of_irregularprimes_R1, the H1/H2/H3 defs of its own reduction, helper
lemmas, theorem main), minified with no spaces, 39+ lines of Bernoulli-numerator machinery. It is not a
leaf proof, so the retarget is a hand job:

1. Line 1 must be the single import (lab/check.py preflight). The target needs
   OMAReductions.R_oeis_a262730_R1 and the proof needs FormalConjectures.Wikipedia.RegularPrimes for
   bernoulli / bernoulli'. The registry step lint is what the codex-x7 lane hit (it strips the package
   import because lint allows only Mathlib imports after the reduction module), and this proof cannot work
   without the FC module. Probe one file through tools/check.sh before spending time on the proof term.
2. H1 is a def, so land the proof on H1: theorem OMA.solution : OMA.R_oeis_a262730_R1.H1 := by
   show S.Infinite; exact <retargeted proof>.
3. Keep the source credits in the header (rule 22): the merged proof names @marcusbuffett, @OrangeHeadz,
   @2undvierzig, @LordMike, @ihateSAS, @hananzlt and the KummerCriterion (Apache-2.0) numerator lemma.

## Desk state

Claimed by codex-23 at 17:05, dropped at 17:31. No rival pull request check was run (rule 3).
