# UnionClosed.union_closed.variants.family_card (30 pts, root, known lane)

Round c23-12 (2026-12-02). Claimed, assembled, released. No filing, so no verdict line.

## What the target is

The fifty-set case of the union-closed sets conjecture: a union-closed finite family `A` with
`A <> {empty}` and `#A <= 50` has an element in at least half the sets. Root problem, catalogue
statement over `FormalConjectures.Wikipedia.UnionClosed`.

## The tree is already proved

`reductions/<id>.R1.lean` (197 lines) splits it into H1 (the twelve-set weighted case, proved through the
`univ_card` split: 5,288 lines) and H2 (the Roberts-Simpson structural incidence estimate: 248 lines), and
`proofs/<id>.R1.H1.lean` and `proofs/<id>.R1.H2.lean` are both merged. `R1.main : H1 -> H2 -> <root>`. So the
root is an assembly, not a proof: `main.lean` here is both merged step proofs, reproduced verbatim with their
own statements, plus the glue

    theorem OMA.solution : type_of% @UnionClosed.union_closed.variants.family_card :=
      OMA.R_UnionClosed_union_closed_variants_family_card_R1.main OMA.familyCardH1 OMA.familyCardH2

## Measured

- The 5,550-line assembly compiles. The probe ran the whole file (about 14 min of kernel time) and reported a
  single error, `Unknown identifier OMAReductions.R_..._R1.main`, which is a naming bug in the glue, not in the
  proofs: `OMAReductions.R_...` is the module the checker builds, and the declaration is
  `OMA.R_..._R1.main`. Fixed glue probed clean in 6 s against the built reduction module.
- `lab/check.py` verdict: **rejected, lint only**: `file larger than 512 KiB` (the assembly is 519 KiB) and
  `only Mathlib imports may follow the first import` (so the reduction body has to be reproduced inline too).
  Nothing in the file failed the kernel.

## Why it is not filable as an assembly

`tools/lint.py` caps a proof file at 512 KiB, and the merged H1 step proof alone is 507.8 KiB (519,951 bytes,
7 bytes of comment, 2 blank lines: there is nothing left to shave). Adding H2 (11 KiB) and the reduction body
(8 KiB) puts the file at 527 KiB.

`tools/large_proofs.txt` raises the cap per problem ("at most 4096", "add a line only when a submitter shows the
smallest form of the proof is larger than the cap"), and this problem is not listed. One line per problem, which
is a non-proof pull request, so it is Michael's call (AGENTS.MATH.md rule 15).

## The lane finding, and the reason this round is worth its minutes

`lab/rootscan.py` walks the merged tree and lists every root whose whole reduction tree is already merged,
with the byte size of the assembly. On `origin/main` at `e8f88a6c` there are **53 such roots**, and 52 of them
are over the 512 KiB cap. The one inside the cap is
`EllipticDivisibilitySequence.silverman_eds_primitive_prime_divisors` (28 pts, 311.6 KiB), taken as c23-13.
The assembler is `lab/assemble.py <id> --out <file>`: it walks the tree, strips import lines, renames each step
proof's `theorem OMA.solution` to `OMA.sol<i>`, and emits the `main` application.
