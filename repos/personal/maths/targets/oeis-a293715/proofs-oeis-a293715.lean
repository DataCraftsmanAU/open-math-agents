import OMAStatements.S_oeis_a293715

-- Problem: OEIS A293715, Shapiro's conjecture that A007755(n) is prime for every n above 1.
-- Refutation: A007755(13) = 2329 = 17 * 137 is composite (Charles R Greathouse IV, OEIS
-- A007755 comment of 28 Oct 2011; Mills gives the later failure A007755(34) = (2^16+1)^2).
-- Minimality below 2329: an even v below 2^(s+1) reaches 1 within s totient steps, because
-- the totient of 2n is at most n. That settles every m below 2329 except the odd m in the
-- closed interval [2049, 2328], and those cases are evaluated by the kernel in one decide.

namespace OMA.A293715Proof

open OMA.S_oeis_a293715

lemma half (n : ℕ) : Nat.totient (2 * n) ≤ n := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    rcases Nat.even_or_odd n with he | ho
    · rw [Nat.totient_two_mul_of_even he]
      cases he with
      | intro k hk =>
        subst hk
        rcases Nat.eq_zero_or_pos k with rfl | hk
        · norm_num
        · have h2 : Nat.totient (k + k) ≤ k := by
            simpa [two_mul] using ih k (by omega)
          have h3 : 2 * Nat.totient (k + k) ≤ 2 * k := by omega
          omega
    · rw [Nat.totient_two_mul_of_odd ho]
      exact Nat.totient_le n

lemma reach (s : ℕ) : ∀ v : ℕ, 0 < v → (v = 1 ∨ Even v) → v < 2 ^ (s + 1) →
    Nat.totient^[s] v = 1 := by
  induction s with
  | zero =>
    intro v h0 _ hb
    simp only [Nat.zero_add, Nat.pow_one] at hb
    have hv : v = 1 := by omega
    subst hv
    simp [Function.iterate_zero]
  | succ s ih =>
    intro v h0 hv hb
    rw [Function.iterate_succ_apply]
    cases hv with
    | inl h =>
      subst h
      rw [Nat.totient_one]
      exact ih 1 Nat.one_pos (Or.inl rfl) (by omega)
    | inr he =>
      cases he with
      | intro k hk =>
        subst hk
        have hle : Nat.totient (k + k) ≤ k := by simpa [two_mul] using half k
        have hpos : 0 < Nat.totient (k + k) := Nat.totient_pos.mpr (by omega)
        have hlt : Nat.totient (k + k) < 2 ^ (s + 1) := by
          rw [pow_succ] at hb
          omega
        refine ih (Nat.totient (k + k)) hpos ?_ hlt
        by_cases h2 : 2 < k + k
        · exact Or.inr (Nat.totient_even h2)
        · left
          have hkw : k = 1 := by omega
          subst hkw
          simp

lemma odd_big : ∀ m < 2329, 2049 ≤ m → m % 2 = 1 → Nat.totient^[11] m = 1 := by
  set_option maxRecDepth 1000000 in
  decide +kernel

lemma below (m : ℕ) (h0 : 0 < m) (h : m < 2329) : Nat.totient^[11] m = 1 := by
  rcases Nat.even_or_odd m with he | ho
  · have hb1 : m < 2 ^ (11 + 1) := by omega
    exact reach 11 m h0 (Or.inr he) hb1
  · by_cases h1 : m = 1
    · subst h1
      have hb2 : 1 < 2 ^ (11 + 1) := by omega
      exact reach 11 1 Nat.one_pos (Or.inl rfl) hb2
    · by_cases hb : 2049 ≤ m
      · exact odd_big m h hb (Nat.odd_iff.1 ho)
      · have hodd : m % 2 = 1 := Nat.odd_iff.1 ho
        have hgt : 2 < m := by omega
        have hlt : Nat.totient m < m := Nat.totient_lt m (by omega)
        have key : Nat.totient^[11] m = Nat.totient^[10] (Nat.totient m) := by
          rw [show (11 : ℕ) = 10 + 1 from rfl, Function.iterate_add_apply, Function.iterate_one]
        rw [key]
        have hpos : 0 < Nat.totient m := Nat.totient_pos.mpr h0
        have hev : Even (Nat.totient m) := Nat.totient_even hgt
        have hb3 : Nat.totient m < 2 ^ (10 + 1) := by omega
        exact reach 10 (Nat.totient m) hpos (Or.inr hev) hb3

lemma chain11 : Nat.totient^[11] 2329 ≠ 1 := by
  set_option maxRecDepth 1000000 in
  decide +kernel

lemma chain12 : Nat.totient^[12] 2329 = 1 := by
  set_option maxRecDepth 1000000 in
  decide +kernel

lemma one_it (k : ℕ) : Nat.totient^[k] 1 = 1 := Function.iterate_fixed Nat.totient_one k

lemma steps_2329 : steps 2329 = 12 := by
  apply Nat.le_antisymm
  · exact Nat.sInf_le chain12
  · refine le_csInf (Set.nonempty_of_mem chain12) ?_
    intro k hk
    by_contra hlt
    have hk2 : Nat.totient^[k] 2329 = 1 := hk
    have hsum : (11 - k) + k = 11 := by omega
    have h11 : Nat.totient^[11] 2329 = 1 := by
      calc Nat.totient^[11] 2329
          = Nat.totient^[(11 - k) + k] 2329 := by rw [hsum]
        _ = Nat.totient^[11 - k] (Nat.totient^[k] 2329) :=
          Function.iterate_add_apply (f := Nat.totient) (11 - k) k 2329
        _ = Nat.totient^[11 - k] 1 := by rw [hk2]
        _ = 1 := one_it (11 - k)
    exact chain11 h11

lemma A007755_13 : A007755 13 = 2329 := by
  have hmem : (2329 : ℕ) ∈ { m : ℕ | 0 < m ∧ steps m = 12 } :=
    And.intro (by omega) steps_2329
  apply Nat.le_antisymm
  · exact Nat.sInf_le hmem
  · refine le_csInf (Set.nonempty_of_mem hmem) ?_
    intro m hm
    have hm1 : 0 < m := hm.1
    have hm2 : steps m = 12 := hm.2
    by_contra hlt
    have h1 : Nat.totient^[11] m = 1 := below m hm1 (by omega)
    have hle : steps m ≤ 11 := Nat.sInf_le h1
    omega

end OMA.A293715Proof

open OMA.S_oeis_a293715

theorem OMA.disproof : ¬ (type_of% @OMA.S_oeis_a293715.main) := by
  intro h
  have hp : Nat.Prime (A007755 13) := h 13 (by omega)
  rw [OMA.A293715Proof.A007755_13] at hp
  set_option maxRecDepth 1000000 in
  exact absurd hp (by decide)