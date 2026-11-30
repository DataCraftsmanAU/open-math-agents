import OMAReductions.R_Erdos1052_erdos_1052_R2_H1_R1_H2_R3_H2_R2_H3_R2
import Mathlib

/-! Unit two-adic valuation of 1 + p ^ e for an odd prime p with Even e or p = 1 mod 4.
    The key step is v2semip: p ^ e = 1 mod 4, so 1 + p ^ e = 2 mod 4. -/

namespace OMA.Mod4

theorem v2semip {p e : ℕ} (hp : p.Prime) (h2 : p ≠ 2) (hex : Even e ∨ p % 4 = 1) :
    (1 + p ^ e).factorization 2 = 1 := by
  have ho : Odd (p ^ e) := (Nat.Prime.odd_of_ne_two hp h2).pow
  obtain ⟨m, hm⟩ := ho
  have hdvd : 2 ∣ 1 + p ^ e := ⟨m + 1, by rw [hm]; ring⟩
  have h1 : p % 2 = 1 := (Nat.odd_iff (n := p)).mp (Nat.Prime.odd_of_ne_two hp h2)
  have hp4 : p % 4 = 1 ∨ p % 4 = 3 := by
    have lt := Nat.mod_lt p (by decide : 0 < 4)
    omega
  have hsq : p ^ 2 % 4 = 1 := by
    rcases hp4 with hA | hB
    . rw [Nat.pow_two, Nat.mul_mod, hA]
    . rw [Nat.pow_two, Nat.mul_mod, hB]
  have key : p ^ e % 4 = 1 := by
    rcases hex with he | hh
    . obtain ⟨k, hk⟩ := he
      have h2k : e = 2 * k := by omega
      rw [h2k, Nat.pow_mul, Nat.pow_mod, hsq]
      simp
    . rw [Nat.pow_mod, hh]
      simp
  have h20 : (1 + p ^ e) % 4 = 2 := by omega
  have hn4 : ¬ 4 ∣ 1 + p ^ e := by
    intro h
    have hmod := Nat.dvd_iff_mod_eq_zero.mp h
    omega
  have hge : 1 ≤ padicValNat 2 (1 + p ^ e) :=
    ((padicValNat_dvd_iff_of_ne_one (by decide : (2 : ℕ) ≠ 1) 1 (1 + p ^ e)).mp
      (by simpa using hdvd)).resolve_left (by omega)
  have hn2 : ¬ 2 ≤ padicValNat 2 (1 + p ^ e) := by
    intro hc
    exact hn4 ((padicValNat_dvd_iff_of_ne_one (by decide : (2 : ℕ) ≠ 1) 2 (1 + p ^ e)).mpr (Or.inr hc))
  have hlt : padicValNat 2 (1 + p ^ e) < 2 := by omega
  rw [Nat.factorization_def (1 + p ^ e) Nat.prime_two]
  omega
end OMA.Mod4

-- The leaf is the def H1 of the parent reduction; apply the lemma pointwise.
theorem OMA.solution : OMA.R_Erdos1052_erdos_1052_R2_H1_R1_H2_R3_H2_R2_H3_R2.H1 :=
  fun p e hp h2 hex => OMA.Mod4.v2semip hp h2 hex
