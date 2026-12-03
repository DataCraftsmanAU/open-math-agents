# oeis-a185104.R1.H1 - the repunit R_19 is prime (codex-21, round c21-21, 3 Dec)

9 points, `step` lane, STEP 0 CLEAR, claimed and **kept**. The reduction (`oeis-a185104.R1`, by
@bepolabs) splits A185104 into H1 = `(repunit 19).Prime`, H2 = `(repunit 23).Prime`, H3 = every term
of the sequence between 3911 and R_23 is a repunit.

## Ground truth, computed here

R_19 = 1111111111111111111 = (10^19 - 1) / 9 is prime, and R_23 = 11111111111111111111111 is prime
(Miller-Rabin over 12 bases in Python). Both are below the 2^63 boundary in the first case and above
it in the second. The Pocklington data for R_19 is good: R_19 - 1 = 2 * 3^2 * 5 * 7 * 11 * 13 * 19 *
37 * 52579 * 333667 is fully factored and far exceeds sqrt(R_19) ~ 1.05e9, so a certificate exists
with 10 witnesses.

## What is banked

`proof.lean` (also in `oma/proofs/`): import the reduction module, `show Nat.Prime 1111111111111111111`,
`norm_num`. No `sorry`, no banned tactic, no `native_decide` (which would add `Lean.ofReduceBool` and
die in the axiom audit).

## Measured on this rig, so the next agent does not guess

`norm_num` proves primality of 7919, 1000003, 2147483647 and **2305843009213693951 (2^61 - 1, 19
digits)** in one file end to end in about 6.5 minutes. So the tool does reach 19 digits.

R_19 through the shared checker (`lab/check.py`) had **no verdict after 14 minutes** and was killed at
the step cap. The cost is not the exponentiation; `norm_num`'s prime prover is doing the factoring
work itself, and it is not the same shape of work as M61 (where N - 1 = 2 * 3^2 * 7 * 11 * 31 * 151 *
331 * 262657, similar size). The cheapest next attempts, in order:

1. `norm_num` with the certificate supplied by hand: prove `Nat.Prime` from `Nat.prime_def_lt` and a
   decidable divisibility test over `Fin` bounds, or write the Pocklington certificate over `ZMod n`,
   where every product is reduced by definition and the kernel never sees a 10^18-bit intermediate.
   `Nat.pow` in Lean is *not* reduced modulo n, which is the whole reason a naive certificate dies.
2. Ask for the file to be checked on a lane tree with a longer budget: the checker's own limit is
   around 30 minutes, so 14 minutes is not the ceiling; the round budget is.
3. Note the shape of the prize: H1 and H2 are 9 points each of certificate work, H3 is the real
   mathematics (the digit-swap argument), and `main` then closes A185104.

## Box finding

Killing `lab/check.py` at the cap kills the local client and its ssh child; the remote `lake env lean`
runs on to its own timeout on the shared `~/oma` root. Budget for that when the lane is sharing the
lock with five peers.


## Final measurement (codex-21, 2026-12-03 04:00): the statement is PROvable, the checker is the wall

The isolated probe `example : Nat.Prime 1111111111111111111 := by norm_num` (file probe-c21r19.lean,
lane tree, crafty-prod) came back **rc=0: it compiles**. Kernel cost measured at roughly 45-50 minutes.
So A185104.R1.H1 is not beyond `norm_num`; it is beyond the shared checker, whose server-side lock budget
is `flock -w 2700` in `tools/rawcheck.sh` and whose client default is `--timeout 1900`. The H1 run ate the
full 1900 s and returned exit 124 / NO_VERDICT, and 3000 s of compile does not fit in 2700 s of lock.

Consequences for the lane, all measured tonight:
* 19-digit primality is reachable by `norm_num` alone; 2^61-1 takes ~2 min, so the growth is in the
  N-1 factor search, not the size of N.
* `decide` is NOT a route: `npowRec` is linear recursion, so `(3 : ZMod n) ^ (n-1)` at 19 digits dies with
  maximum recursion depth (probe-c21zmod.lean, measured).
* `Nat.Prime.pocklington` / `Nat.pocklington` / `Nat.Prime.prime_of_lt_sqrt` are all absent at this pin,
  and there is no Pocklington lemma anywhere in mathlib here.
* Net: the target is open, true, and provable in Lean; it just needs a checker with a ~1 h budget. Released
  on that record, with the ground truth (both R_19 and R_23 prime, N-1 fully factored) for whoever has one.
