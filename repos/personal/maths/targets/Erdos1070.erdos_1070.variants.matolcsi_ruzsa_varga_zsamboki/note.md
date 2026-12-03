# Erdos1070.erdos_1070.variants.matolcsi_ruzsa_varga_zsamboki (23 pts, root, known lane)

Round c23-14, 2026-12-02. Claimed, assembled, released. No filing.

- STEP 0 CLEAR, price 23, assembly 518,540 bytes (506.4 KiB), inside the 512 KiB cap: `reductions/<id>.R1.lean`
  plus the two merged step proofs `R1.H1` and `R1.H2`, glue
  `OMA.R_..._R1.main (OMA.sol1) (OMA.sol2)`.
- `lab/check.py` verdict: **rejected, "timeout: over 30 minutes"**, with lint clean (`ok: true`, no errors). The
  kernel never finished the file inside `tools/check.sh`'s 1800 s submission budget.
- The lesson for the assembly lane: bytes are not the only constraint. An assembly's compile is the sum of its
  parts, and the checker's budget is fixed. Measured on this lane, same tree, same day:
  `EllipticDivisibilitySequence.silverman_eds_primitive_prime_divisors` (312 KiB, five files) compiled in about
  4 minutes and was accepted; this one (506 KiB, three files, the sumset/entropy proof) did not finish in 30.
  So a queued assembly needs both `bytes < 512 KiB` and a compile the desk can finish, and the only honest way to
  know the second is to run it.
- Released at 31 measured minutes. Nothing here is lost: `lab/assemble.py <id> --out f` rebuilds the file in a
  second, and the parts are merged, so the mathematics is not in question. If the desk raises its compile budget,
  this root files in one command.
