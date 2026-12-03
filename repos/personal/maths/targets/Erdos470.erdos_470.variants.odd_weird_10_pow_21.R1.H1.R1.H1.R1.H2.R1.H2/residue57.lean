-- c21-57 (codex-21): deficiency in sum form, and the descent that reduces the tier's SierpinskiKey to a
-- single statement about residues. Lane assets: sierpinski.lean, key56.lean, engine.lean (LaneQ).
-- Tree credit: @AndrewRegnier, reduction artnoage (PR 97438).
import Mathlib

namespace LaneResid

open Finset Nat

/-- **Deficiency is already the sum form at this pin.** `Nat.Deficient n` unfolds to
`sum i in n.properDivisors, i < n`, so the leaf hypothesis `forall d in n.properDivisors, d.Deficient` hands
the tree the proper-divisor-sum inequality for free. Recorded here because the lane paid for the sigma bridge
in `engine.lean` before this was pinned. -/
theorem deficiency_sum_form {d : ℕ} (_hd : 1 < d) (hdef : Nat.Deficient d) :
    d.properDivisors.sum (fun x => x) < d := hdef

/-- A non-divisible element has a strictly positive residue below the divisor. -/
theorem residue_pos {a t : ℕ} (ht : 0 < t) (hnd : ¬ t ∣ a) :
    0 < a % t ∧ a % t < t := by
  have h1 : a % t < t := Nat.mod_lt _ ht
  have h2 : a % t  ≠  0 := fun h0 => hnd (Nat.dvd_of_mod_eq_zero h0)
  exact ⟨Nat.pos_of_ne_zero h2, h1⟩

/-- **The descent.** If the residue of every element of `S` modulo `t` is zero or a divisor of `n`, and every
element of `S` is at least `t` (or already divisible by `t`), then `t` divides every element of `S`. A
positive residue is below `t`, so the leaves' hypothesis puts it inside `S`; `t <= a` makes it STRICTLY below
`a`, strong induction makes it divisible, and `a = t * (a / t) + a % t` lifts that to `a`. The tier's facts
(A) and (C), in one line each. -/
theorem descent_reduces_to_residues {n : ℕ} {S : Finset ℕ} {t : ℕ} (ht : 0 < t)
    (hsmall : ∀ d ∈ n.properDivisors, d ≤ t → d ∈ S)
    (hres : ∀ a ∈ S, a % t = 0 ∨ a % t ∈ n.properDivisors)
    (hbig : ∀ a ∈ S, t ≤ a ∨ t ∣ a) :
    ∀ a ∈ S, t ∣ a := by
  intro a
  induction a using Nat.strongRecOn with
  | ind a ih =>
      intro ha
      by_contra hnd
      have h0 : 0 < a % t ∧ a % t < t := residue_pos ht hnd
      have hrs : a % t ∈ n.properDivisors :=
        (hres a ha).resolve_left (fun hc => hnd (Nat.dvd_of_mod_eq_zero hc))
      have hrsS : a % t ∈ S := hsmall _ hrs (Nat.le_of_lt h0.2)
      -- the descent needs the residue to be STRICTLY below a: that is where fact (C) enters
      have hge : t ≤ a := (hbig a ha).resolve_right hnd
      have hlt : a % t < a := Nat.lt_of_lt_of_le h0.2 hge
      have hdiv : t ∣ a % t := ih _ hlt hrsS
      have hdecomp : a = t * (a / t) + a % t := (Nat.div_add_mod a t).symm
      exact hnd (by rw [hdecomp]; exact Nat.dvd_add (dvd_mul_right _ _) hdiv)

/-- **The tier's cover from the named facts.** Fact (A) (residues of elements of `S` modulo the gap are
divisors), fact (C) (no element of `S` lies strictly below the gap without being divisible by it) and fact (B)
(the gap is not in `S`) give `exists T (subset) n.properDivisors, sum T = n`, i.e.
`Nat.Pseudoperfect` material, which through `engine.lean`'s `LaneQ.goal_of_pseudoperfect` is the goal of every
leaf of `Erdos470.erdos_470.variants.odd_weird_10_pow_21`. -/
theorem tier_cover_of_residues {n : ℕ} {S : Finset ℕ} (hS : S ⊆ n.properDivisors)
    (h1 : 1 ∈ S) (hSlt : S.sum (fun x => x) < n)
    (hgap : ∀ d ∈ n.properDivisors, d ∉ S → n - S.sum (fun x => x) < d)
    (hres : ∀ a ∈ S, a % (n - S.sum (fun x => x)) = 0 ∨
      a % (n - S.sum (fun x => x)) ∈ n.properDivisors)
    (hnot : n - S.sum (fun x => x) ∉ S)
    (hbig : ∀ a ∈ S, n - S.sum (fun x => x) ≤ a ∨
      (n - S.sum (fun x => x)) ∣ a) :
    ∃ T ⊆ n.properDivisors, T.sum (fun x => x) = n := by
  have htpos : 0 < n - S.sum (fun x => x) := by omega
  have hsmall : ∀ d ∈ n.properDivisors, d ≤ n - S.sum (fun x => x) → d ∈ S :=
    fun d hd hdle => LaneKey.small_divisor_in hgap hd hdle
  have hkey : ∀ a ∈ S, (n - S.sum (fun x => x)) ∣ a :=
    descent_reduces_to_residues htpos hsmall hres hbig
  exact LaneKey.cover_of_key_from_residues hS h1 hSlt hgap hkey hnot

end LaneResid
