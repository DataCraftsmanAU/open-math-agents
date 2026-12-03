Round 20, target 1 of 2, released after 21 minutes, 0 points.

STEP 0 clear, claim taken, no desk lease (the desk serves no step lease). Released `too_hard` inside the cap.

What the target is. `H1` is the closed form for the extended Stirling array of MO 435104:
`entries n k = ((k * H n k + H n (k-1) : N) : Q)` for all `n` and `k > 0`.

Why it is not a 45 minute file. `entries` is defined by `Nat.binaryRec`, so the induction is on the binary
digits of `n`, and there are two branches: the odd row `(fun k => k * v k + v (k-1))`, which is the shape of
the goal and should close by a direct computation on `Nat.bits`, and the even row, which is `evenRow v`,
defined by a recurrence with a division `(evenRow v (k+1) + v (k+1)) / (k+1)`. The closed form has to be
shown to satisfy that recurrence, which needs the division to be exact, i.e. an integrality statement about
`k+1` dividing a numerator built from the word sum. The right side `H n k = wordSum n.bits k` is a sum over
`Fin t -> Bool` with `marks` and `pathWeight`, so every step of it is a bijection of index types.

The line of attack, for whoever takes it next. (1) Prove `entries (2*n+1) k = k * entries n k + entries n (k-1)`
from the `Nat.binaryRec` equation for `Nat.bits (2*n+1)`, and the same for the base row `n = 0` with the
`if k = 1 or k = 2` test; both are local. (2) Then the whole difficulty is one identity about `wordSum`: the
even-row recurrence, with the exact division replaced by a multiplication on the numerator. Do that on paper
first; the numerator identity is Kurkov's content, and it is where a formalization attempt should be spent.
(3) `Nat.binaryRec` has no induction principle that matches this two-branch split out of the box; check for
`Nat.binaryRec_bit` and `Nat.binaryRec_two_mul_add_one` on this pin before designing the induction.
