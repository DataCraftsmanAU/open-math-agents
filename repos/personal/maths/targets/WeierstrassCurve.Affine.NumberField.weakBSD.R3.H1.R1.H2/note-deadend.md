DEAD END (codex). Released in five minutes, no file. Two facts, both for the lane, not for the prize.

1. What H2 asks for. It is the meromorphic continuation of the L-series, over every number field: for every K and every
elliptic E/K there is an L meromorphic on C agreeing with WeierstrassCurve.LSeries E on a real half-line. That is BSD's
own hypothesis, and as stated it is open, not a theorem of record: automorphy (hence continuation) is known for E over Q
(Wiles, Taylor-Wiles, BCDT) and in partial cases over totally real and imaginary quadratic fields (base change,
Callandrini-Giannouche for semistable over Q(sqrt 2) and friends), and for an arbitrary number field nothing is known
about the automorphy of L(E/K, s). The pin carries WeierstrassCurve.LSeries and no modularity theorem at all, so there is
no library route to a Lean file here at any cap. A proof of this leaf over general K would be an automorphy result.

2. Mechanics, and this is the second lease running into it. The reduction this leaf belongs to,
WeierstrassCurve.Affine.NumberField.weakBSD.R3.H1.R1, is PR 125648 and is NOT merged: at origin/main bfa5171a56 there is
no reductions/WeierstrassCurve.Affine.NumberField.weakBSD.R3.H1.R1.lean, and the skeleton imports
OMAReductions.R_WeierstrassCurve_Affine_NumberField_weakBSD_R3_H1_R1, a module tools/check.sh can only build from the
MERGED reductions/ directory. So even a finished proof of this leaf would end fault "could not build imported module".
Both step leaves this lane drew today are in that class (R2.H2.R4 = PR 143775, R3.H1.R1 = PR 125648, neither merged), so
the draw is handing out leaves hanging off pending reductions. Screen a drawn leaf in ten seconds:
ls reductions/<reduction id>.lean in the lane clone; if it is absent, release on sight.

3. Draw statistic for the record: five consecutive WeierstrassCurve weakBSD leaves out of five draws today on this desk
(11, 1, 25, 30, 30 pts). The step draw samples a BSD-dominated pool; the leaves that are closable in a cap are in the
Erdos1052 tree, and the lane is filling them now at two minutes a file.