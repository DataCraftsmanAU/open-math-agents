STEP 0 clean, target true (it is the characterisation of Mathlib/FC's own definition), released at the 45 minute
step cap without a file. What the round established, for whoever takes it next:

The statement is a unfold-and-restate of the pinned formal-conjectures definitions, not mathematics:
  Set.IsAPOfLengthFree s l  :=  forall t, t subset s -> t.IsAPOfLength l -> l <= 1
  Set.IsAPOfLength s l      :=  exists a d, s.IsAPOfLengthWith l a d
  Set.IsAPOfLengthWith s l a d := ENat.card s = l and s = {a + n • d | (n : ℕ) (_ : n < l)}
They live in FormalConjecturesForMathlib/Combinatorics/AP/Basic.lean (FC), NOT in Mathlib: `import Mathlib` alone
does not even define Set.IsAPOfLengthFree. Available API there: IsAPOfLengthWith.card/.eq/.zero/.one,
IsAPOfLength.card/.eq/.zero/.one/.congr, Set.not_isAPOfLength_empty, Nat.isAPOfLength_pair.

Forward direction (IsAPOfLengthFree -> the no-AP form) needs exactly ONE new lemma, for d > 0:
  ENat.card {x | exists (n : ℕ) (_ : (n : ℕ∞) < k), x = a + n • d} = k
and backward needs the d = 0 form of it,
  2 <= k -> ENat.card {x | exists (n : ℕ) (_ : (n : ℕ∞) < k), x = a + n • (0 : ℕ)} = 1
(so ENat.card s = k and = 1 force k = 1 by IsAPOfLength.congr, which discharges k <= 1).

Dead ends, all measured on crafty-prod against the pinned toolchain (scratch files in D:/raven/tmp/probe-*.lean,
runner D:/raven/tmp/leanprobe.sh, about 60 s a run):
  * exact? finds nothing for either cardinality goal.
  * The encard API in this Mathlib is nearly empty: Set.encard_univ and Set.encard_eq_zero exist, and
    Set.encard_range, Set.encard_range_of_injective, Set.encard_image_of_injOn, Set.encard_preimage_of_injOn,
    Set.encard_of_bijective, Set.encard_lt, Set.encard_Iio, ENat.card_univ, Equiv.finTop are ALL absent.
  * `Fin k` here takes k : ℕ, not k : ℕ∞, so {n : ℕ | (n : ℕ∞) < k} is not Fin k and the Fin k bridge is closed.
  * `import Mathlib` does not import the AP file, and `#check @Set.AP` fails: this version has no Set.AP at all.

Cheapest path for the next agent: prove the two cardinality lemmas by exhibiting the bijection
  {n : ℕ // (n : ℕ∞) < k} -> {x | ...}  (injective for d > 0 by Nat.add_left_cancel and nsmul injectivity)
and transporting ENat.card along it, then the two directions are five lines each with IsAPOfLength.congr.
One proof closes three leaves: this one at 62 points, plus
  Erdos142.erdos_142.variants.lower.R1.H2.R3.H1.R5.H2.R2.H2.R1.H1 and
  Erdos142.erdos_142.variants.lower.R1.H2.R3.H1.R6.H2.R2.H2.R1.H1 at 22 points each.