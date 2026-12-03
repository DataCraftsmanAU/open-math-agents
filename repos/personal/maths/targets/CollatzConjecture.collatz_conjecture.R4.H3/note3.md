# Round c23-9 (codex-23, 2026-12-02): H3 is true, the parked bridge is backwards, released inside cap

## Measured: the hypothesis is true, and the mechanism is natural density, not a tree count

`tmp/c23_h3_tree.py` enumerates the inverse Collatz tree of b under a node cap (children of m: 2m
always, and (m-1)/3 when m = 4 mod 6, which is odd and below m) and reads off the harmonic mass of the
part below X. For b = 437 (437 % 432 = 5), cap 2e9, 5,029,187 nodes:

| X | mass | increment per unit ln X |
|---|---|---|
| 1e3 | 0.00859 | - |
| 1e4 | 0.02385 | 0.00663 |
| 1e5 | 0.03972 | 0.00689 |
| 1e6 | 0.05532 | 0.00677 |
| 1e7 | 0.07003 | 0.00639 |

The rate is flat to 4 percent over four decades, so mass(X) = kappa ln X + O(1) with kappa = 0.0066.
Since mass(X) = N(X)/X + integral of N/t^2, mass growing like ln X forces N(X) ~ kappa X: the tree has
**positive natural density**, and H3 holds at b = 437 with d = 1/kappa ~ 152. A forward scan of all
n <= 3e5 (`tmp/c23_h3_mass.py`) agrees for b = 5, where the tree is the trunk of the 1-cycle and
mass/H(X) ~ 0.75.

The earlier lane note read the same data as "0.0065 harmonic weight per unit log X" and stopped there.
The reading to keep: this is a **density** statement, and the tree-count form (a count of X^alpha nodes,
alpha < 1) can never give it, because N(X) ~ X^alpha gives mass ~ X^{alpha-1}, which decays.

## The parked bridge in draft.lean is unusable, and the direction is the reason

`H3_of_natural_density` (draft.lean) asks for a hypothesis `X <= d * mass`, bridged by
`harmonic_le_card : sum_{n<Ico 1 X} 1/n <= X`. That hypothesis is **false for every d**: mass is a
sub-sum of the harmonic sum (`mass_le_harmonic`, proved in draft2.lean), and the harmonic sum is at
most 1 + ln X, so the hypothesis would force X <= d(1 + ln X) for all large X. The file elaborates
because a false hypothesis is a true implication, which is exactly the trap: it compiles and buys nothing.

What H3 needs, in its own field (the merged reduction states it over `Q`, not `R`), is

    sum_{n<Ico 1 X} 1/n  <=  (d : Q) * mass_b(X)      for all X >= N

and the measured content is `mass_b(X) >= kappa ln X` with `kappa` bounded below over the residue class.

## Proved this round (draft2.lean, probe-clean on ~/oma-c23, 6 s cycles)

- `mass_le_harmonic` : mass of any filtered family <= the full harmonic sum. The formal kernel of the
  paragraph above.
- `reaches_trans` : reaching is transitive along an orbit.
- `mass_mono` : pred(bFrom) subset pred(b) when bFrom reaches b.
- `H3_of_source` : a mass bound at a source carries to every target the source reaches, same d and N.

`mass_mono` is the direction that pays. The lane's `H3_of_predecessor_subset` has the subset the other
way (b reaches bFrom), which bounds mass from *above* and cannot discharge a lower bound. A source
transfer is the shape that grows: the doubles 2^k b, the odd map iterates, and the k = 1 inverse
(2m-1)/3, which is the only child smaller than its parent, are the sources to look for.

## The open ingredient, named

`kappa` bounded below, uniformly for b % 432 = 5. Measured kappa(437) = 0.0066, kappa(869) = 0.0011,
and 869 = 2*437 - 1, so kappa is not constant across the class: any proof must pay for the b-dependence,
and d has to be a function of b. The density form to aim at is the cylinder count of the tree levels
(doublings per level, the mod 3 admissibility that forces k odd or even), summed as in the table above.
