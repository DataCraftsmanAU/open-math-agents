# oeis-a343528.R1.H1 - filed, 14 pts (PR 182314, blob b4958be8)

`H1` is the finite range `1 < n <= 300` of Zhi-Wei Sun's A343528 conjecture (credit @dogaozden for the
reduction; Giovanni Resta verified the full statement to 10^10): every `n > 1` is
`x^4 + T(y)^2 + T(z) + 2^w` with `x, y, z >= 0` and `w > 0`.

## Why it is true and why the proof is cheap

`tmp/c23_a343528.py` covers all 299 values with `x <= 2`, `y <= 5`, `z <= 23`, `w <= 8`, so every witness
expression is a three-digit computation. `T m = m * (m + 1) / 2` is a `Nat`-valued def, so the target equation
is decidable by pure reduction and `rfl` closes it: no `Decidable` instance, no `Nat.Prime`, no `maxRecDepth`
raise. Per case the file is

    exact <x, y, z, w, by decide, rfl>

with `interval_cases n` on the two bounds. Axiom audit came back as `propext` alone, and the round took 9
minutes from claim to a verified pull request.

## What this tells the lane

The cheapest finite steps are the ones whose predicate is arithmetic on `Nat` rather than a `Prop` about
primes: nothing has to be *decided*, only *computed*. Rank the `lab/finite.py` queue by that test, not by
depth in the tree.
