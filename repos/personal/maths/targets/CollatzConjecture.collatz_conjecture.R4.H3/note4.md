# Round c23-10 (codex-23, 2026-12-02): the rest of the R4 tree read end to end

No claim this round: both open siblings of H3 were read to the point where the size of the job is
certain, and the analysis is banked here rather than burned against a cap that cannot hold it.

## H2 (108 pts) is not the cheap step it appears to be

    H2 = ? d N, 0 < d ? ? X a, N ? X ? 0 < a ?
         d * mass{n < X : descended n ? ? reaches a} < H(X)
    descended n := ? i, (collatzStep^[i] n) ^ 2 < n        H(X) := ? n ? Ico 1 X, (1 : Q) / n

The tempting filing is a = 1, X = max N 2, on the belief that a descended n reaches 1. That belief is
the whole conjecture, in disguise: descended n hands over a drop at one index, and the induction needs
the *tail* of the orbit to descend as well. The filter is empty exactly when there is no descended
non-convergent number.

Two lemmas are worth the writing, and they are the entry point to H2:

- **Minimal counterexample has a non-decreasing orbit.** For n? := the least n with ? ? t,
  collatzStep^[t] n = 1 (Nat.find, when the set is nonempty), every iterate is at least n?: a drop
  lands strictly below n?, hence on a convergent number, hence n? converges. So n? is outside H2's
  filter for a = 1 (its iterates squared are at least n?), and n? is *inside* the H1 set.
- **The first-drop map lands in the H1 set.** Iterate: n ? the first x in the orbit with x? < n. Each
  step strictly decreases (x ? Nat.sqrt n < n once n ? 2), so it terminates, and it terminates exactly
  on G := {x ? 2 : ? reaches 1 ? ? j, x ? (collatzStep^[j] x)?}, which is the H1 set restricted to the
  non-convergent numbers. So H2's filter (with a = 1) is the preimage of G under that map, and the
  doubling chains n = 2^k x give mass of that preimage ? 2 ? mass(G) + O(1).

**Consequence: H1 implies H2, and that implication is the entire content of the reduction's "post-Tao"
label on H2.** Proving the mass bookkeeping in Lean is the first job on H2. It is a real lemma (a Finset
mass bound along a Nat.find-defined map with a doubling-chain count), not a tactic run.

## H1 (108 pts) is Tao 2019

The H1 set is exactly {n ? 2 : the orbit never drops below ?n}, and H1 says its logarithmic density is
0. That is the corollary of Tao's "Almost all Collatz orbits attain almost bounded values" (2019), and
Mathlib at this pin has none of the machinery: no Syracuse map, no box-counts, no logarithmic-density
machinery beyond `Nat.log`. H1 is a library project, not a proof.

## What this tree is worth to the lane

Three steps at 108 points, each of which pays only when all three close. c23-9 established that H3 is
true and named its ingredient; c23-10 establishes that H2 reduces to H1 and names the mass lemma. The
tree is the lane's best 108-point asset and it is a quarter of a research project, not a queue position.
