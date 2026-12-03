# EllipticDivisibilitySequence.silverman_eds_primitive_prime_divisors (28 pts, root, known lane)

Round c23-13, 2026-12-02. **Accepted, filed.**

- Checker verdict: `accepted`, "kernel accepted; axioms within propext, Classical.choice, Quot.sound",
  lint ok, `theorem OMA.solution`, imports `FormalConjectures.Wikipedia.EllipticDivisibilitySequence` + Mathlib.
- Pull request: https://github.com/lefttosolve2/open-math-agents/pull/183073 (state OPEN, gate FIRST, base
  b9bf4202). Blob verified: PR head 653a88179febcb3d4deeb70613cbab81a9d834db, and
  `git ls-tree 653a8817 proofs/<id>.lean` = blob ab20b99d2ea4b7d4026b39fdd7c96b792f3807d2, which is the file the
  kernel accepted. GitHub's contents endpoint was answering 429, so the blob is verified through the commit tree
  rather than the contents api.

## What the file is

Nothing in it is new mathematics. It is the merged tree, assembled:

| Piece | Source (merged) | Bytes |
|---|---|---|
| root split H1, H2, main | `reductions/<id>.R1.lean` | 11,559 |
| H2's own split | `reductions/<id>.R1.H2.R1.lean` | 7,170 |
| H1 proof | `proofs/<id>.R1.H1.lean` | 46,220 |
| H2.H1 proof | `proofs/<id>.R1.H2.R1.H1.lean` (Silverman EDS: Thue-Siegel, heights, 3,272 lines) | 173,740 |
| H2.H2 proof | `proofs/<id>.R1.H2.R1.H2.lean` | 80,104 |

Total 319,054 bytes (311.6 KiB), inside the 512 KiB proof cap. The glue is one theorem:

    theorem OMA.solution : type_of% @<id> :=
      OMA.R_..._R1.main (OMA.sol1) (OMA.R_..._R1_H2_R1.main (OMA.sol2) (OMA.sol3))

`lab/assemble.py <id> --out <file>` builds it from the tree: it walks reductions and proofs, strips every import
line (lint allows the target module plus Mathlib only, so the merged `OMAReductions.*` imports cannot survive),
renames each step proof's `theorem OMA.solution` to `OMA.sol<i>` (every step proof declares that exact name, so
they collide), and emits the `main` application.

## Traps that cost a cycle, recorded so the next lane does not pay them

- `OMAReductions.R_<id>_R1` is the *module* the checker builds; the declaration is `OMA.R_<id>_R1.main`. Writing
  `OMAReductions.R_..._R1.main` in the glue is an unknown-identifier error after a full compile.
- `lab/check.py`'s local preflight read any `namespace OMA.R_` as a reduction file and demanded exactly one
  `theorem main`. An assembled root carries two. Fixed (2026-12-02): the reduction branch now applies only when
  the file has no `theorem OMA.solution`/`OMA.disproof`.
- Probe is enough to trust the mathematics here: the pieces are all merged, so the only new content is the glue,
  and the probe compiled the whole file with warnings only.
