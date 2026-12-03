import Mathlib

open scoped BigOperators

/-!
Core of the abundancy-index spine for the Erdos470 census leaf (lane codex-23, round c23-18, clone oma-c23).

The leaf is the card-ten branch of the census of odd primitive abundant numbers below 10^21:
`∀ n < 10 ^ 21, Odd n → n.Abundant → (∀ d ∈ n.properDivisors, d.Deficient) → 3 ∣ n →
n.primeFactors.card = 10 → n.factorization 3 = 1 → n.Pseudoperfect`. Its two hard hypotheses quantify
over every divisor of `n`, which is why no `decide` reaches them (c23-16 measured: killed at 540 s). The
census handles them through the abundancy index I(n) = sigma(n)/n, and these lemmas are the dictionary
between the Mathlib definitions and the index, plus the monotonicity that makes testing maximal proper
divisors enough. Mathlib only, so it probes inside the lane tree, where no OMAReductions olean exists.

E laboration notes for the lane, each one learned the expensive way at this pin:
* Sum in `ℚ` (`s.sum fun x => (x : ℚ)`) rather than coercing an `ℕ`-sum. `(s.sum id : ℚ)` forces
  `id : ℕ → ℚ`, and `Nat.cast (s.sum id)` in an equation leaves the cast target stuck.
* `s.sum fun x => (x : ℚ) < y` parses the comparison INSIDE the lambda. Parenthesise the sum.
* The order-field division lemmas are the `₀`-suffixed ones: `lt_div_iff₀`, `div_lt_iff₀`,
  `div_le_div_iff₀`.
* `Nat.mem_divisors` is `x ∈ n.divisors ↔ (x ∣ n ∧ ¬ n = 0) ∧ x ≠ n` when
  combined with `Finset.mem_erase`, so the pattern is `⟨ ⟨ hxdvd, hnn ⟩, hxne ⟩`.
* `Finset.sum_image`'s injectivity is on the summed function `g`, and the equation is positional after
  `s`, `f`, `g`.
-/

namespace C23core

/-- The abundancy index, `sigma(n)/n` as a rational. -/
noncomputable def idx (n : ℕ) : ℚ := (n.divisors.sum fun x => (x : ℚ)) / n

/-- Casting a divisor sum commutes with summing the cast. -/
lemma cast_sum_id (s : Finset ℕ) :
    Nat.cast (s.sum (id : ℕ → ℕ)) = s.sum fun x => (x : ℚ) := by
  rw [Nat.cast_sum]
  simp

lemma properDivisors_erase (n : ℕ) (hn : n ≠ 0) :
    n.properDivisors = n.divisors.erase n := by
  apply Finset.ext
  intro x
  have h1 : x ∈ n.properDivisors ↔ x ∣ n ∧ x < n := Nat.mem_properDivisors
  have h2 : x ∈ n.divisors.erase n ↔ x ≠ n ∧ x ∈ n.divisors := Finset.mem_erase
  have h3 : x ∈ n.divisors ↔ x ∣ n ∧ n ≠ 0 := Nat.mem_divisors
  rw [h1, h2, h3]
  constructor
  · rintro ⟨ hxdvd, hxlt ⟩
    exact ⟨ (by omega : x ≠ n), hxdvd, hn ⟩
  · rintro ⟨ hxne, hxdvd, _ ⟩
    exact ⟨ hxdvd,
      Nat.lt_of_le_of_ne (Nat.le_of_dvd (Nat.pos_of_ne_zero hn) hxdvd) (by omega : x ≠ n) ⟩

lemma idx_eq_sum (n : ℕ) (hn : n ≠ 0) :
    (n.divisors.sum fun x => (x : ℚ)) = (n : ℚ) + (n.properDivisors.sum fun x => (x : ℚ)) := by
  have h : n ∈ n.divisors := Nat.mem_divisors.mpr ⟨ Nat.dvd_refl n, hn ⟩
  have h2 := Finset.sum_erase_add n.divisors (fun x => (x : ℚ)) h
  have key : (n.properDivisors.sum fun x => (x : ℚ)) =
      (n.divisors.erase n).sum fun x => (x : ℚ) := by rw [properDivisors_erase n hn]
  rw [key]
  linarith

/-- Abundance is the index above 2. -/
lemma two_lt_idx (n : ℕ) (hn : n ≠ 0) :
    (2 : ℚ) < idx n ↔ n < n.properDivisors.sum (id : ℕ → ℕ) := by
  have hnq : (0 : ℚ) < n := by exact_mod_cast Nat.pos_of_ne_zero hn
  have hs := idx_eq_sum n hn
  unfold idx
  rw [hs, lt_div_iff₀ hnq]
  constructor
  · intro h
    have h2 : (n : ℚ) < n.properDivisors.sum fun x => (x : ℚ) := by linarith
    rw [← cast_sum_id (s := n.properDivisors)] at h2
    exact Nat.cast_lt.mp h2
  · intro h
    have h1 : (2 : ℚ) * (n : ℚ) < (n : ℚ) + Nat.cast (n.properDivisors.sum (id : ℕ → ℕ)) := by
      have h2 : ((2 * n : ℕ) : ℚ) <
          ((n + n.properDivisors.sum (id : ℕ → ℕ) : ℕ) : ℚ) :=
        Nat.cast_lt.mpr (by omega : 2 * n < n + n.properDivisors.sum (id : ℕ → ℕ))
      rw [Nat.cast_mul, Nat.cast_add] at h2
      exact h2
    rw [← cast_sum_id (s := n.properDivisors)]
    exact h1

/-- Deficiency is the index below 2. -/
lemma idx_lt_two (n : ℕ) (hn : n ≠ 0) :
    idx n < (2 : ℚ) ↔ n.properDivisors.sum (id : ℕ → ℕ) < n := by
  have hnq : (0 : ℚ) < n := by exact_mod_cast Nat.pos_of_ne_zero hn
  have hs := idx_eq_sum n hn
  unfold idx
  rw [hs, div_lt_iff₀ hnq]
  constructor
  · intro h
    have h2 : (n.properDivisors.sum fun x => (x : ℚ)) < (n : ℚ) := by linarith
    rw [← cast_sum_id (s := n.properDivisors)] at h2
    exact Nat.cast_lt.mp h2
  · intro h
    have h1 : (n : ℚ) + Nat.cast (n.properDivisors.sum (id : ℕ → ℕ)) < (2 : ℚ) * (n : ℚ) := by
      have h2 : ((n + n.properDivisors.sum (id : ℕ → ℕ) : ℕ) : ℚ) <
          ((2 * n : ℕ) : ℚ) :=
        Nat.cast_lt.mpr (by omega : n + n.properDivisors.sum (id : ℕ → ℕ) < 2 * n)
      rw [Nat.cast_add, Nat.cast_mul] at h2
      exact h2
    rw [← cast_sum_id (s := n.properDivisors)]
    exact h1

/-- **Monotonicity along divisibility.** `a ∣ n → I(a) ≤ I(n)`: the divisors of `a` times the
cofactor are a subset of the divisors of `n`, so the index of `a` is a sub-sum of the index of `n`. This is
the lemma that lets the census test only the maximal proper divisors of a primitive abundant number. -/
lemma idx_le_idx_of_dvd {a c : ℕ} (ha : 0 < a) (hc : 0 < c) :
    idx a ≤ idx (a * c) := by
  have h1 : (0 : ℚ) < a * c := by exact_mod_cast (Nat.mul_pos ha hc)
  have key : (a.divisors.sum fun x => (x : ℚ)) * (c : ℚ) ≤
      (a * c).divisors.sum fun x => (x : ℚ) := by
    have hsub : (a.divisors.image (fun d => d * c)) ⊆ (a * c).divisors := by
      intro y hy
      rw [Finset.mem_image] at hy
      obtain ⟨ d, hd, rfl ⟩ := hy
      rw [Nat.mem_divisors]
      exact ⟨ Nat.mul_dvd_mul_right (Nat.dvd_of_mem_divisors hd) c, by positivity ⟩
    have hle : (a.divisors.sum fun d => (d * c : ℚ)) ≤
        (a * c).divisors.sum fun x => (x : ℚ) := by
      have hdiv : ∀ d : ℕ, d * c / c = d := fun d => by
        rw [Nat.mul_comm, Nat.mul_div_cancel_left d hc]
      have hsum2 : (a.divisors.image (fun d => d * c)).sum (fun x => (x : ℚ)) =
          a.divisors.sum fun d => (d * c : ℚ) := by
        classical
        refine Finset.sum_bij' (fun x _ => x / c) (fun d _ => d * c) ?_ ?_ ?_ ?_ ?_
        · intro x hx
          rw [Finset.mem_image] at hx
          obtain ⟨ d, hd, rfl ⟩ := hx
          rw [hdiv]
          exact hd
        · intro d hd
          exact Finset.mem_image_of_mem _ hd
        · intro x hx
          rw [Finset.mem_image] at hx
          obtain ⟨ d, hd, rfl ⟩ := hx
          rw [hdiv]
        · intro d _
          exact hdiv d
        · intro x hx
          rw [Finset.mem_image] at hx
          obtain ⟨ d, hd, rfl ⟩ := hx
          rw [hdiv]
          simp [Nat.cast_mul]
      rw [← hsum2]
      exact Finset.sum_le_sum_of_subset_of_nonneg hsub (fun x _ _ => by positivity)
    have hmul : (a.divisors.sum fun x => (x : ℚ)) * (c : ℚ) =
        a.divisors.sum fun d => (d * c : ℚ) := by
      rw [Finset.sum_mul]
    rw [hmul]
    exact hle
  have hmid : idx a = (a.divisors.sum fun x => (x : ℚ)) * (c : ℚ) / (a * c : ℚ) := by
    unfold idx
    field_simp [show (a : ℚ) ≠ 0 from by positivity,
      show (a * c : ℚ) ≠ 0 from by positivity]
  rw [hmid]
  unfold idx
  push_cast
  rw [div_le_div_iff₀ h1 h1]
  exact mul_le_mul_of_nonneg_right key (by positivity)

/-- Deficiency passes to the maximal proper divisors: if every proper divisor is deficient then each
`n / p` for `p ∈ n.primeFactors` has index below 2. -/
lemma idx_div_prime_lt_two {n p : ℕ} (hn : n ≠ 0) (hp : p.Prime) (hpd : p ∣ n)
    (hdef : ∀ d ∈ n.properDivisors, d.Deficient) : idx (n / p) < 2 := by
  have hpos : 0 < n := Nat.pos_of_ne_zero hn
  have hdiv : n / p ∈ n.properDivisors := by
    rw [Nat.mem_properDivisors]
    exact ⟨ Nat.div_dvd_of_dvd hpd, Nat.div_lt_self hpos hp.one_lt ⟩
  have hpos' : 0 < n / p := Nat.div_pos (Nat.le_of_dvd hpos hpd) hp.pos
  exact (idx_lt_two (n / p) (ne_of_gt hpos')).mpr (hdef _ hdiv)

end C23core

#print axioms C23core.cast_sum_id
#print axioms C23core.properDivisors_erase
#print axioms C23core.idx_eq_sum
#print axioms C23core.two_lt_idx
#print axioms C23core.idx_lt_two
#print axioms C23core.idx_le_idx_of_dvd
#print axioms C23core.idx_div_prime_lt_two
