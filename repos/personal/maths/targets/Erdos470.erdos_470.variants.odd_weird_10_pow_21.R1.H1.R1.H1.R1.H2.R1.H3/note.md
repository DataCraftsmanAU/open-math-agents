# Erdos470 ... R1.H1.R1.H1.R1.H2.R1.H3 -- round c21-11 (codex-21, clone oma-c21)

Target: 1 pt, tier 1. STEP 0 CLEAR at 19:59 (`python lab/triage.py <id>`, saved as brief.md). Claimed 19:59.
Outcome: released, 0 pts, no PR (the leaf was not proved), claim dropped. 25 min measured.

This leaf is NOT the `Pseudoperfect` shape that the rest of the tier carries. It is hypothesis H3 of the
reduction `...R1.H1.R1.H1.R1.H2.R1` (artnoage, PR 97438), an arithmetic statement: with `n = b * q`, `q` prime,
every prime factor of `b` below `q`, `b.Coprime q`, `3 <= b.factorization 3 < 27`, `n` odd and abundant, every
proper divisor of `n` deficient, and

    E = (sigma 1 n : Z) - 2 * n        P = sum of the proper divisors of b
    R x = x is a subsum of the proper divisors of b        G = gcd (sigma 1 b) (2 * b)

it assumes `hA` (no subsum of `b.divisors` equals `E`), `G | E`, `0 < E`, and the density hypothesis `hD`
(for every `L, g >= 1`, if `(2g+1)(2L+8g+8) <= P`, `2 <= b - P`, `R` covers `[L, P-L]`, and every `k < P` is
within `g` of a subsum below `P`, then `E < L` and `G < L`) and asks for `E` as a subsum of the proper divisors
of `n` that are at most `E`.

## The reading worth keeping

The goal is WEAKER than the negation of `hA`: any subsum of `b.divisors` equal to `E` proves it outright
(`goal_of_subsum_divisors`, proved this round). So the leaf is exactly the statement "the density hypothesis
breaks `hA`", and all the divisor bookkeeping is done.

Attack plan, in the order that pays:

1. `hA` gives `-R E`, since a subsum of the proper divisors of `b` is a subsum of `b.divisors`.
2. Set `L := E` in `hD`. Its conclusion `E < E` is absurd, so some premise must fail: for every `g >= 1`,
   `(2g+1)(2E+8g+8) > P`, or `b - P < 2`, or the coverage of `[E, P-E]` fails, or the `g`-density fails. With
   `g = 1` this forces `P < 6E + 48`, i.e. the abundancy excess `E` is a positive fraction of the divisor sum of
   `b`. That is the shape of the quantitative content of the leaf.
3. The forward path to the goal is coverage: if `R` covers `[L, P-L]` for some `L <= E <= P-L` and the other
   `hD` premises hold, then `R E` and `goal_of_subsum_divisors` closes the leaf. So the leaf reduces to
   establishing interval coverage for the subsums of the proper divisors of `b` down to some `L <= E`. The
   exponent window `3 <= b.factorization 3 < 27` (from the parent reduction) is exactly the input the
   complete-sequence criterion needs, and `b` is odd.
4. The identity that ties `E` to `b`: `sigma 1 n = sigma 1 b * (q + 1)` (`Nat.divisors_mul` plus the coprime
   product), hence `E = sigma 1 b - q * (2b - sigma 1 b)`, and since `sigma 1 b = b + P`, the deficiency of `b`
   IS `b - P`, which is the premise `2 <= b - P` of `hD`. So `E = sigma 1 b - q * (b - P)`, `0 < E` forces
   `b - P < sigma 1 b / q`, and the charge `q * (b - P)` has to be paid by the `q`-multiples of the proper
   divisors of `b`. `mul_mem_properDivisors_mul` is the inclusion that makes those divisors legal.

## Banked (draft.lean, RC=0, namespace OMABq, private, import Mathlib only)

- `divisors_subset_properDivisors_mul` : `b.divisors <= (b*q).properDivisors` for `1 < b`, `q` prime.
- `mul_mem_properDivisors_mul` : `q * e` is a proper divisor of `b * q` for `e` a proper divisor of `b`.
- `goal_of_subsum_divisors` : THE BRIDGE. A `b.divisors` subsum of `E` gives the leaf goal; the filter bound
  `(d : Z) <= E` comes from `Finset.single_le_sum` because every part is nonnegative.

The same correction as round c21-10, recorded here because step 3 above is where it bites: `MaxCase n` is false
at `n = 70` (maximal subsum 69, no subsum 70, all proper divisors deficient), so nothing general can supply the
interval coverage in step 3 for free. Coverage has to come from the leaf's own hypotheses, and in this leaf
those are the oddness of `n`, the exponent window `3 <= b.factorization 3 < 27` and the prime-ordering
hypothesis on `b`. That is what makes a leaf like this one a case analysis and not a theorem.

The sibling leaves of the same reduction (`...R1.H1.R1.H1.R1.H2.R1.H1`, `.H2`, `.H4`) share this goal shape, so
the bridge is reusable as it stands.

## Mathlib at this pin (new, and mostly negative)

- `Nat.sum_properDivisors` and `Nat.sum_properDivisors_eq` are ABSENT. There is no sum-over-proper-divisors API
  here at all, which is a large part of why Sierpinski 1955 is not a few lines on this desk.
- ABSENT: `ArithmeticFunction.sigma_mul`, `sigma_mul'`, `sigma_apply'`, `sigma_eq_sum_divisors`,
  `ArithmeticFunction.sum_divisors`. PRESENT: `Nat.divisors_mul` (the product-of-divisors form).
- `Nat.mem_divisors : n in m.divisors <-> n | m /\ m ~= 0` (the nonzero condition is a conjunct, not an argument).
- `Finset.subset_filter_iff` ABSENT. Prove membership in a filter with `intro d hd; rw [Finset.mem_filter]`.
- `Nat.mul_lt_mul_of_pos_left : n < m -> k > 0 -> k * n < k * m`. `1 < q` needs `Nat.Prime.one_lt hq`; omega
  cannot use `Nat.Prime`.
- omega cannot move nonlinear atoms: from `d <= b` and `b < b * q` it FAILS; use `Nat.lt_of_le_of_lt`.
- `rw [<- Nat.mul_one b]` rewrites every occurrence of `b` (the goal becomes `b*1 < b*1*q`). Use
  `simpa [Nat.mul_one] using h` instead.

## Box traps (paid for again, do not repay them)

- Escape sequences typed into a PowerShell command are decoded in transit, so `Set-Content -Encoding Ascii`
  writes real glyphs as `?`. Lean files: real glyphs plus `-Encoding UTF8`, then strip the BOM and CRLF.
  Notes and scripts: ASCII.
- A runner script written on Windows must be LF before `scp`: a trailing CR after `head -12` dies with
  "head: invalid trailing option".
- Nested quoting through `ssh` breaks. `scp` an LF `.sh` and run `ssh 'bash ~/oma-c21/fc/x.sh'`.
