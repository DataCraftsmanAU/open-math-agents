-- c21-58 (codex-21): the c21-56/57 residue route is CLOSED (its hypotheses are inconsistent), and the
-- leaf's real shape is the DEFICIENT b case, which the lane's q-side bridge cannot reach.
-- Lane assets used: engine.lean (LaneStruct, LaneLeaf), qside.lean (LaneQ).
-- Tree credit: @AndrewRegnier, reduction artnoage (PR 97438).
import Mathlib

namespace LaneDef58

open Finset Nat

/-- **The degeneracy.** With `1 ∈ S`, "the gap divides every element of `S`" forces the gap to be 1. -/
theorem gap_one_of_dvd_all {n : ℕ} {S : Finset ℕ} (h1 : 1 ∈ S)
    (hkey : ∀ a ∈ S, (n - S.sum (fun x => x)) ∣ a) :
    n - S.sum (fun x => x) = 1 :=
  Nat.dvd_one.mp (hkey 1 h1)

/-- **The c21-56/57 route is closed, not open.** `1 ∈ S`, "the gap divides every element of `S`" and "the gap
is NOT in `S`" cannot hold together: the gap is 1 and 1 is in `S`. So `LaneKey.cover_of_key_from_residues`
(and `LaneResid.tier_cover_of_residues`, which feeds it) is TRUE ONLY VACUOUSLY -- no set in any leaf of
`Erdos470...odd_weird_10_pow_21` can satisfy its hypotheses. The (A)/(B)/(C) programme of c21-57 is finished
as a route: facts (A) and (C) give divisibility by the gap, the gap is then 1, and 1 is in `S`, contra (B). -/
theorem route_hypotheses_inconsistent {n : ℕ} {S : Finset ℕ} (h1 : 1 ∈ S)
    (hkey : ∀ a ∈ S, (n - S.sum (fun x => x)) ∣ a)
    (hnot : (n - S.sum (fun x => x)) ∉ S) : False := by
  rw [gap_one_of_dvd_all h1 hkey] at hnot
  exact hnot h1

/-- The same fact as a non-existence: no divisor set feeds the c21-57 endgame. -/
theorem no_set_feeds_the_key_route (n : ℕ) :
    ¬ ∃ S : Finset ℕ, S ⊆ n.properDivisors ∧ 1 ∈ S ∧ S.sum (fun x => x) < n ∧
      (∀ a ∈ S, (n - S.sum (fun x => x)) ∣ a) ∧ (n - S.sum (fun x => x)) ∉ S := by
  intro h
  rcases h with ⟨S, _, h1, _, hkey, hnot⟩
  exact route_hypotheses_inconsistent h1 hkey hnot

/-- **Maximality is exactly the gap hypothesis the leaves carry.** If `S` has the largest sum among the
feasible subsums of the proper divisors of `n`, then every proper divisor outside `S` exceeds the gap. -/
theorem hgap_of_maximal {n : ℕ} {S : Finset ℕ}
    (hmax : ∀ T ⊆ n.properDivisors, T.sum (fun x => x) ≤ n → T.sum (fun x => x) ≤ S.sum (fun x => x))
    (hS : S ⊆ n.properDivisors) (hSle : S.sum (fun x => x) ≤ n) :
    ∀ d ∈ n.properDivisors, d ∉ S → n - S.sum (fun x => x) < d := by
  intro d hd hdN
  obtain ⟨hdvd, hdne⟩ := Nat.mem_properDivisors.mp hd
  have hdpos : 1 ≤ d := by
    by_contra hz
    have hd0 : d = 0 := by omega
    rw [hd0] at hdvd
    rcases hdvd with ⟨k, hk⟩
    omega
  have hU : S ∪ {d} ⊆ n.properDivisors :=
    Finset.union_subset hS (Finset.singleton_subset_iff.mpr hd)
  have hsum : (S ∪ {d}).sum (fun x => x) = S.sum (fun x => x) + d := by
    rw [Finset.sum_union (Finset.disjoint_singleton_right.mpr hdN), Finset.sum_singleton]
  by_cases hle : (S ∪ {d}).sum (fun x => x) ≤ n
  · exfalso
    have hbest := hmax _ hU hle
    rw [hsum] at hbest
    omega
  · rw [hsum] at hle
    omega

/-- **The excess in the deficient form.** With `P` the proper-divisor sum of `b` and `d = b - P` its
deficiency, the leaf's excess is `E = (P + b) - q * d`. -/
theorem excess_eq_deficiency {b q : ℕ} (hq : q.Prime) (hb : 1 < b) (hcop : b.Coprime q) :
    ((sigma 1 (b * q) : ℤ) - 2 * (b * q : ℤ)) =
      ((∑ d ∈ b.properDivisors, (d : ℤ)) + (b : ℤ)) -
        (q : ℤ) * ((b : ℤ) - ∑ d ∈ b.properDivisors, (d : ℤ)) := by
  rw [LaneQ.excess_eq_qside hq hb hcop]
  ring

/-- **The deficient-b bridge (the route the tier's leaves are on).** The leaf's own `L, g` premise opens with
`2 ≤ b - P`, i.e. `b` is DEFICIENT, so `LaneQ.goal_of_pseudoperfect` (which needs a subset of
`b.properDivisors` summing to `b`) cannot apply: a deficient `b` has no such subset. The construction that does
work runs the other way: drop from `b.divisors` a subset whose sum is `q` times the deficiency of `b`. So the
tier's open facts are exactly these two, both named here:
  (D1) `q * (b - P)` is a subsum of `b.divisors`;
  (D2) `b ≤ E`.
With them the leaf goal is `b.divisors` MINUS that subsum. -/
theorem goal_of_deficiency_subsum {b q : ℕ} (hq : q.Prime) (hb : 1 < b) (hcop : b.Coprime q)
    (_hE : 0 < (sigma 1 (b * q) : ℤ) - 2 * ((b * q : ℕ) : ℤ))
    (hbE : (b : ℤ) ≤ (sigma 1 (b * q) : ℤ) - 2 * ((b * q : ℕ) : ℤ))
    (C : Finset ℕ) (hC : C ⊆ b.divisors)
    (hCsum : ∑ d ∈ C, (d : ℤ) =
      (q : ℤ) * ((b : ℤ) - ∑ d ∈ b.properDivisors, (d : ℤ))) :
    ∃ s ⊆ (b * q).properDivisors.filter (fun d : ℕ =>
        (d : ℤ) ≤ (sigma 1 (b * q) : ℤ) - 2 * ((b * q : ℕ) : ℤ)),
      ∑ d ∈ s, (d : ℤ) = (sigma 1 (b * q) : ℤ) - 2 * ((b * q : ℕ) : ℤ) := by
  refine ⟨b.divisors \ C, ?_, ?_⟩
  · refine Finset.subset_iff.mpr (fun d hd => ?_)
    rw [Finset.mem_sdiff] at hd
    rw [Finset.mem_filter]
    refine ⟨LaneQ.divisors_subset_properDivisors_mul (Nat.Prime.one_lt hq) hb hd.1, ?_⟩
    have hdvb : d ∣ b := (Nat.mem_divisors.mp hd.1).1
    have hdb : (d : ℤ) ≤ (b : ℤ) := by exact_mod_cast Nat.le_of_dvd (by omega) hdvb
    linarith
  · have hsd : ∑ d ∈ b.divisors \ C, (d : ℤ) =
        ∑ d ∈ b.divisors, (d : ℤ) - ∑ d ∈ C, (d : ℤ) := by
      have h : (∑ d ∈ b.divisors \ C, (d : ℤ)) + ∑ d ∈ C, (d : ℤ) =
          ∑ d ∈ b.divisors, (d : ℤ) := Finset.sum_sdiff hC
      omega
    rw [hsd, hCsum, LaneQ.sum_divisors_eq hb]
    exact (excess_eq_deficiency hq hb hcop).symm

end LaneDef58
