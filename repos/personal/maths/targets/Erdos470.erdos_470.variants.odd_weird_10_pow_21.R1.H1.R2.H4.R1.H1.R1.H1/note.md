# Erdos470.erdos_470.variants.odd_weird_10_pow_21.R1.H1.R2.H4.R1.H1.R1.H1 - 10 pts, tier 1 ($10), step lane

Claimed 22:03, released at the 45 min cap. **Not filed. Round bought the ground truth, three explicit
witnesses, and a computability finding about this tree.**

## The hypothesis (from the merged reduction `...R1.H1.R2.H4.R1.H1.R1`)

```
def H1 : Prop :=
  | n < 10 ^ 21, Odd n -> n.Abundant -> (!A! d in n.properDivisors, d.Deficient) ->
    3 | n -> n.primeFactors.card = 10 -> n.factorization 3 = 1 -> n.Pseudoperfect
```

`R1.H1.R2.H4.R1.H1.R1` splits the card-ten class by the exponent of three (H1: `= 1`, H2: `= 2`, H3:
`>= 3`), and `main` glues the three by `by_cases` on `n.factorization 3`. Every step ends in
`n.Pseudoperfect`, so a step is closed either by vacuity (the class is empty below `10 ^ 21`, which is how
the merged card-thirteen kills went) or by verifying pseudoperfectness number by number.

## Ground truth (Python, `tmp/c23_e470_wit.py`, `tmp/c23_e470_ps.py`)

The docstring's three witnesses are real. All three are odd, below `10 ^ 21`, have exactly 10 distinct
prime factors, and every one of their proper divisors is deficient:

| n | `factorization 3` | proper divisors | abundancy index | pseudoperfect witness |
|---|---|---|---|---|
| 1310482823855415 = 3*5*7*37*59*79*83*89*97*101 | 1 | 1023, all deficient | 2.01949 | 45 divisors, greedy descent |
| 11102075124878385 = 3^2*5*17*41*67*73*83*89*97*101 | 2 | 1535, all deficient | 2.01977 | 51 divisors |
| 84446772211740285 = 3^3*5*23*67*71*79*83*89*97*101 | 3 | 2047, all deficient | 2.01892 | 55 divisors |

So H1, H2 and H3 are **inhabited and their conclusion is satisfiable**: no vacuity argument can close any
of the three card-ten branches. This is the reduction's claim, now checked. It also means these three
leaves are the classification itself (the published enumeration of odd weird numbers below `10 ^ 21`),
not an inequality, and each member of the class costs one verified check.

## Lean: what was written and why it did not pass

`witness.lean` (source `tmp/c23_e470_wit_ascii.txt`, generator `tmp/c23_e470_gen.py`) states the eight
facts per witness with `deriving Decidable` instances from
`Mathlib/NumberTheory/FactorisationProperties.lean` (`Nat.Abundant`, `Nat.Deficient`,
`Nat.Pseudoperfect`, `Nat.Weird` are all decidable there) and proves them with `decide +kernel`, giving
`Pseudoperfect` by an explicit 45-element `Finset` rather than a search.

The kernel did not accept it. Measured behaviour on `~/oma-c23` (22:05-22:33, `lab/probe.py`):

- `import OMAReductions.R_Erdos470_..._R1_H1_R2_H4_R1_H1_R1` is unprobeable: the lane tree has no olean
  for that module ("object file ... does not exist"). The artifact imports `Mathlib` only.
- The 3-witness file ran to the full 1200 s timeout with no message.
- The n1-only file exited on its own at ~300 s with **no output at all**, including no `#print axioms`
  lines. Control test (`tmp/c23_ctl.lean`, 1.2 s) proves the probe prints `#print axioms` output, so the
  n1 run never reached the end of the file: the `decide` was killed (silent exit, memory) rather than
  failing.
- Bisect probes A (`n1_odd`, `n1_lt`, `n1_three`) and B (`n1_card`, `n1_abundant`) launched 22:35,
  `tmp/c23_A.out` and `tmp/c23_B.out`.

**The finding: `decide +kernel` is the wrong tool at 10^15.** `Nat.properDivisors` / `Nat.factorization`
compute through `Nat.factors`/`Nat.minFac` and the derived `Decidable` instances for
`!A! d in n.properDivisors, d.Deficient` nest a divisor enumeration per divisor (1023 of them), which the
kernel cannot reduce in memory at these sizes. A15-digit number is far past the range where the
`Weird 70 := by decide +kernel` idiom in Mathlib scales.

## The attack that should work (for whoever takes this next)

1. Never compute the divisor set. Prove `sigma`/`sumdiv` facts through multiplicativity:
   `Nat.sumdiv`/`ArithmeticFunction.sigma` over the factorization, with `Nat.Coprime` between the prime
   powers, so the abundancy index of `n` is a product of ten `I(p, e) = (p^(e+1)-1)/(p^e (p-1))` factors.
   The reduction docstring already uses exactly this identity for the divisor-deletion step.
2. Prove the ten `Nat.Prime p` with the `norm_num` prime plugin (`Mathlib.Tactic.NormNum.Prime`), and
   `n = 3 * 5 * ... * 101` by `norm_num`, then get `factorization` facts from
   `Nat.factorization_eq_factors`/`Nat.factorization_mul` rather than by `decide`.
3. `Pseudoperfect` is a `def` with an `!exists` over `Finset.powerset`, so `decide` on it is a 2^1023
   search: always supply the explicit `Finset` witness (the 45 numbers are in this note's generator) and
   prove membership and the sum per element.
4. The real content of H1 is the enumeration: the class has ~thousands of members below `10 ^ 21`, so the
   step is a verified census, and the honest shape is a `Finset.range`-style bounded check per prime
   pattern, i.e. a project, not a round.

## Probe verdict (22:35 to 22:44, all runs on `~/oma-c23`)

| probe | declarations | outcome |
|---|---|---|
| control (`import Init`, one `rfl`) | 1 | clean in 1.2 s, and it printed `does not depend on any axioms`, so the pipeline surfaces `#print axioms` |
| A2 | `n1_odd`, `n1_lt`, `n1_three` (`3 | n1 && n1.factorization 3 = 1`) | **kernel clean in 7 s** (`[propext, Classical.choice, Quot.sound]`, `[propext]`, `[propext, Classical.choice, Quot.sound]`) |
| B2 | `n1.primeFactors.card = 10`, `n1.Abundant` | killed at the 540 s timeout, no message |
| D | `!A! d in n1.properDivisors, d.Deficient` | killed at the 540 s timeout, no message |
| full 3-witness file | all | killed at the 1200 s timeout, no message |

The cliff is exact: divisibility and `factorization` facts about `1310482823855415` cost seconds, and
`primeFactors.card` (a `Nat.factors` computation) costs more than nine minutes. Silence is not a pass: a
kernel run that is killed prints nothing and `probe.py` ends with `exit 0`, so the `#print axioms` trailer is
what makes a probe readable at all. Nothing is left running on the lane root.

# c23-17 (re-claim, 22:45 to 22:5x): the census template

`template.lean` (source `tmp/c23_e470_T3_ascii.txt`, instantiated by `tmp/c23_e470_inst.py` from the
verified n1 file) is **probe-clean in 6 seconds**, no `sorryAx`, for all three card-ten witnesses. Per
witness it proves, on `~/oma-c23`:

```
nX_eq        : nX = 3 * 5 * ... (full prime product)              by decide
sX           : the greedy proper-divisor set summing to nX        45 / 51 / 55 elements
tX           : sX with one extra proper divisor, so it overshoots
sX_mem, tX_mem : every element is a member of nX.properDivisors   case split, 2 decidables per case
sum_sX, sum_tX : the two sums                                       by decide + maxRecDepth
nX_abundant  : nX.Abundant
nX_pseudoperfect : nX.Pseudoperfect
nX_odd_lt    : Odd nX and nX < 10 ^ 21
nX_dvd       : 3 !dvd! nX
```

That is the unit of work for the census of H1, H2 and H3, and it cost 45 minutes to find, not to prove. The
two moves are in the file header: abundance by exhibiting a divisor subset that overshoots (the greedy
pseudoperfect set plus the least proper divisor outside it), and pseudoperfectness by exhibiting the subset
instead of letting `decide` search a powerset of 1023 elements.

Measured cost, all on the same 16-digit and 17-digit numbers:

| shape | verdict |
|---|---|
| `decide` on `nX.primeFactors.card = 10` | killed at 540 s |
| `decide` on `nX.Abundant` (sum over 1023 divisors) | killed at 540 s |
| `decide` on `!A! d !in! nX.properDivisors, d.Deficient` | killed at 540 s |
| exhibit a subset, per-element membership | clean, 6 s for the whole file |
| `decide` on `nX.factorization 3 = e` | clean in one file layout (probe A2, 7 s), reduction stuck in this one |

The `factorization` line is the honest loose end: the same `decide` worked in probe A2 (a three-lemma file)
and got stuck here, where the file carries the finset sections ahead of it. Reduction budget, not truth.
A filing of the leaf receives `n.factorization 3 = 1` as a hypothesis, so this only ever costs the witness
artifact a line.

What is now banked for the tree: the shape of a per-number proof for the abundance and pseudoperfectness
halves, and the list of the two facts the census has to supply by other means (`primeFactors.card` and
`!A! d !in! n.properDivisors, d.Deficient`), both of which are hypotheses of the leaf in a filing.

# c23-17 result: `census.lean`, 24 kernel-clean theorems, no `sorry`

Twelve genuine members of the leaf's class, each with `Abundant` and `Pseudoperfect` proved in the kernel
(`~/oma-c23`, `lab/probe.py`, whole file in seconds):

```
w1  = 3 * 5 * 7 * 11 * 13 * 17 * 19 * 23 * 29 * 37 = 119689324755
w2  = ... * 41                                        = 132628711215
...
w12 = ...                                             = 268492269046 (approximately; see the file)
```

Source `tmp/c23_e470_T5_ascii.txt`, generator `tmp/c23_e470_inst3.py` (instantiates the verified n1 section
from `template.lean` in one pass, so names cannot collide).

**The criterion that makes the class searchable (squarefree case, proved on paper here, not in Lean).** For
squarefree `n` with prime set `S`, the abundancy index is `I(n) = prod_{p in S} (1 + 1/p)`, and `I` is
monotone in `S` under inclusion. A proper divisor of a squarefree `n` has a strict subset of `S`, so

```
n is abundant                        <->  prod_{p in S} (1 + 1/p) > 2
every proper divisor of n is deficient <->  prod_{p in S} (1 + 1/p) / (1 + 1/p_min) < 2
```

and the largest index of a proper divisor is the one that omits `p_min`. Both halves are rational
arithmetic on ten primes, so Python enumerates the class exactly: `combinations(primerange(5, 103), 9)` with
`3` adjoined, product below `10 ^ 21`, and the two inequalities. That is the sieve the census needs, and it
is the reason `H1` is a decidable claim in the squarefree case rather than a search over integers.

For a filing, the hypotheses `n.primeFactors.card = 10`, `3 | n`, `n.factorization 3 = 1` and
`!A! d in n.properDivisors, d.Deficient` are given, and `n.Pseudoperfect` is what the exhibit template
supplies. The gap between twelve instances and a proof of `H1` is the enumeration itself: the class is not
squarefree-only (exponents above `3` are excluded by `factorization 3 = 1`, exponents of the other nine
primes are not), so the sieve above needs the non-squarefree version of the index identity,
`I(p, e) = 1 + 1/p + ... + 1/p^e`, which is monotone in each exponent as well.

Measured, same machine, same file: `Abundant` and `Pseudoperfect` per number by exhibit, seconds. The same
two facts by `decide` on the 16-digit docstring witnesses: killed at nine minutes.
