-- c21-56 (codex-21): the divisibility half of SierpinskiKey, the one proposition the Erdos470 odd-weird tier
-- is waiting on. Lane assets used: sierpinski.lean (cover_of_gap_dvd), engine.lean (max_subsum, LaneQ).
-- Tree credit: @AndrewRegnier, reduction artnoage (PR 97438).
import Mathlib

namespace LaneKey

open Finset Nat

/-- **The reduction of the key to divisibility.** If the gap `t = n - sum S` divides every element of `S`,
then it divides `n`: it divides the sum, and `n` is the sum plus the gap. -/
theorem gap_dvd_n_of_dvd_all {n : ℕ} {S : Finset ℕ} (hSle : (S.sum (fun x => x)) ≤ n)
    (hdvd : ∀ a ∈ S, (n - S.sum (fun x => x)) ∣ a) :
    (n - S.sum (fun x => x)) ∣ n := by
  have hdsum : (n - S.sum (fun x => x)) ∣ S.sum (fun x => x) :=
    Finset.dvd_sum (fun a ha => hdvd a ha)
  have hsum : S.sum (fun x => x) + (n - S.sum (fun x => x)) = n := by omega
  have hboth := Nat.dvd_add hdsum (dvd_refl (n - S.sum (fun x => x)))
  rwa [hsum] at hboth

/-- **Small divisors are inside.** The leaves' hypothesis says every divisor OUTSIDE `S` exceeds the gap, so
every divisor at or below the gap is INSIDE `S`. This is the contrapositive the descent runs on. -/
theorem small_divisor_in {n : ℕ} {S : Finset ℕ}
    (hgap : ∀ d ∈ n.properDivisors, d ∉ S → n - S.sum (fun x => x) < d)
    {r : ℕ} (hr : r ∈ n.properDivisors) (hrle : r ≤ n - S.sum (fun x => x)) : r ∈ S := by
  by_contra hnot
  have hgt : n - S.sum (fun x => x) < r := hgap r hr hnot
  omega

/-- The gap of a feasible subsum containing `1` is positive and below `n`, so it is a genuine candidate
divisor: this is the side condition every closing lemma wants. -/
theorem gap_lt_n {n : ℕ} {S : Finset ℕ} (h1 : 1 ∈ S) (hSlt : S.sum (fun x => x) < n) :
    n - S.sum (fun x => x) < n := by
  have hpos : 0 < S.sum (fun x => x) := by
    calc (0 : ℕ) < 1 := by decide
      _ ≤ S.sum (fun x => x) :=
        Finset.single_le_sum (f := fun x => x) (fun i _ => Nat.zero_le i) h1
  omega

/-- **The `gap in S` branch, named.** The naive closing lemma ("if the gap lies in `S` then a cover already
exists") is FALSE as written: the probe found a counterexample, and the doubling trick that fixes it in the
even case is barred in this tree because the leaf's `n` is odd, so `2 t` is never a divisor of `n`. What the
branch does give is the divisibility, which is the key: -/
theorem key_of_gap_in {n : ℕ} {S : Finset ℕ} (_hS : S ⊆ n.properDivisors)
    (hSle : S.sum (fun x => x) ≤ n)
    (hkey : ∀ a ∈ S, (n - S.sum (fun x => x)) ∣ a)
    (_hgap : (n - S.sum (fun x => x)) ∈ S) :
    (n - S.sum (fun x => x)) ∣ n :=
  gap_dvd_n_of_dvd_all hSle hkey

/-- **The key, in the shape the tier needs.** `SierpinskiKey` in `sierpinski.lean` says the gap divides `n`.
This is the half that is reachable by descent: the gap divides every element of `S`, and `gap_dvd_n_of_dvd_all`
turns that into the key. The descent itself needs one more fact about this tree, and it is named here: the
residue `a % t` of an element `a` of `S` has to be a divisor of `n` before `small_divisor_in` can place it in
`S`, and that is exactly the step where primitivity (every proper divisor is deficient) enters. -/
def KeyFromResidues (n : ℕ) : Prop :=
  ∀ S ⊆ n.properDivisors, 1 ∈ S → (S.sum (fun x => x) < n) →
    (∀ d ∈ n.properDivisors, d ∉ S → n - S.sum (fun x => x) < d) →
    (∀ a ∈ S, (n - S.sum (fun x => x)) ∣ a)

theorem cover_of_key_from_residues {n : ℕ} {S : Finset ℕ} (hS : S ⊆ n.properDivisors)
    (h1 : 1 ∈ S) (hSlt : S.sum (fun x => x) < n)
    (_hgap : ∀ d ∈ n.properDivisors, d ∉ S → n - S.sum (fun x => x) < d)
    (hkey : ∀ a ∈ S, (n - S.sum (fun x => x)) ∣ a)
    (hnot : (n - S.sum (fun x => x)) ∉ S) :
    ∃ T ⊆ n.properDivisors, T.sum (fun x => x) = n := by
  have hdvn : (n - S.sum (fun x => x)) ∣ n :=
    gap_dvd_n_of_dvd_all (Nat.le_of_lt hSlt) hkey
  exact LaneSierp.cover_of_gap_dvd hS h1 hSlt hnot hdvn

end LaneKey
