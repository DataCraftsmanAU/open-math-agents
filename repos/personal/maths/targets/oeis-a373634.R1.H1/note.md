Round 20 target: `oeis-a373634.R1.H1` (38 pts, step lane, `Lease: none`, parent reduction merged).

Statement. `9314` is not a practical number plus a 17-gonal number, the nonrepresentability half of Somu and
Tran's conjecture that 9314 is the largest such integer.

The proof. `polygonal k <= 9314` forces `k <= 35` (the 36th 17-gonal number is 9486), so a decomposition
`p + polygonal k = 9314` leaves 36 values of `p`. Each is refuted by one witness: a number at most `p` that is
no sum of distinct divisors of `p`, which is the failure of Srinivasan's defining property of a practical
number. The witnesses are small (2 to 121, and 26 of the 36 are 2, 4 or 8), so for each `p` the divisors of
`p` that are at most the witness form a short literal list (at most 9 entries), and the kernel is asked only
for numeral arithmetic: which numbers below the witness divide `p`, and which sublist sums are reachable.

Cost note, and it is the reason this leaf was left open. The obvious `decide` targets are both traps on this
pin:
* `Nat.Prime n` by `decide` for a four digit `n` fails with "maximum recursion depth has been reached", so
  primality is not a tool here, and this problem does not need it.
* `Nat.divisors` inside a `decide` gets stuck: `{d in divisors 9314 | d <= 4}.val.sort (· <= ·) = [1, 2]` does
  not reduce, because the decision procedure for a `Finset` ball over a sorted multiset is the classical one.
  So no divisor set is ever computed by the kernel. The file states the two divisor facts as a ball over
  `List.range (m + 1)` (which does compute) and a list literal, and never touches `Nat.divisors` in a `decide`.
* The 122-case ball for `p = 8478` needs `set_option maxRecDepth 2000000 in` before the theorem; the default
  65536 dies. The ledger's earlier note about `maxRecDepth` applying per declaration is confirmed.

The reusable piece is `exists_sublist_sum_eq`: a sum over a finset whose members lie in a list is a sum over a
sublist of that list. It turns a `Finset` subset-of-divisors hypothesis into a decidable statement about
`List.sublists`, which is the bridge every "n is not practical / not representable as a sum of distinct terms"
leaf needs. Names on this pin: `List.Sublist.cons a h : l₁ <+ l₂ → l₁ <+ a :: l₂` (the tail rule), the cons
rule is `List.Sublist.append (List.Sublist.refl [a]) h`, and `List.mem_bind` does not exist (`List` has no
`bind` constant; the monad bind is `concatMap`).
