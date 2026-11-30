import OMAReductions.R_oeis_a216496_R1

-- Step oeis-a216496.R1.H1: hypothesis H1 of reduction oeis-a216496.R1
-- Credit: @DataCraftsmanAU
-- 557 is a term and exactly 24 terms lie below it, so nth IsTerm 24 = 557 (Nat.nth_count).
-- Below 841 = 29^2 a number is prime iff it is at least 2 and no prime up to 23 properly divides
-- it, so IsTerm is decided by a Boolean test with constant-size inner loops.

open OMA.S_oeis_a216496

namespace OMA.Oeis216496H1

def SP : List ℕ := [2, 3, 5, 7, 11, 13, 17, 19, 23]

def primeB (n : ℕ) : Bool := 2 ≤ n && SP.all (fun q => n % q != 0 || q == n)

theorem primeB_iff (n : ℕ) (hn : n < 841) : primeB n = true ↔ Nat.Prime n := by
  have hSP : ∀ q ∈ SP, Nat.Prime q := by
    intro q hq
    simp only [SP, List.mem_cons, List.not_mem_nil, or_false] at hq
    rcases hq with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> norm_num
  simp only [primeB, Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true, Bool.or_eq_true,
    bne_iff_ne, ne_eq, beq_iff_eq]
  constructor
  · rintro ⟨h2, h⟩
    by_contra hnp
    have hm := Nat.minFac_prime (show n ≠ 1 by omega)
    have hsq : Nat.minFac n ^ 2 ≤ n := Nat.minFac_sq_le_self (by omega) hnp
    have hlt : Nat.minFac n < 29 := by nlinarith
    have hd := Nat.minFac_dvd n
    generalize hmf : Nat.minFac n = m at hm hlt hd
    have hmem : m ∈ SP := by
      interval_cases m <;> first | (simp [SP]; done) | exact absurd hm (by norm_num)
    rcases h m hmem with h1 | h1
    · exact h1 (Nat.mod_eq_zero_of_dvd hd)
    · exact hnp (h1 ▸ hm)
  · intro h
    refine ⟨h.two_le, fun q hq => ?_⟩
    by_cases hqn : q = n
    · exact Or.inr hqn
    · left
      intro hmod
      have hdv : q ∣ n := Nat.dvd_of_mod_eq_zero hmod
      rcases (Nat.Prime.eq_one_or_self_of_dvd h q hdv) with h1 | h1
      · exact absurd h1 (hSP q hq).one_lt.ne'
      · exact hqn h1

def termB (p : ℕ) : Bool :=
  primeB p && !((List.range (p / 3)).any (fun i =>
    3 * (i + 1) < p && primeB (p - (i + 1)) && primeB (p - 2 * (i + 1)) &&
      primeB (p - 3 * (i + 1))))

theorem termB_iff (p : ℕ) (hp : p < 841) : termB p = true ↔ IsTerm p := by
  have hpr : ∀ m, m ≤ p → (primeB m = true ↔ Nat.Prime m) := fun m hm => primeB_iff m (by omega)
  simp only [termB, IsTerm, InA094383, Bool.and_eq_true, Bool.not_eq_true', List.any_eq_false,
    List.mem_range, decide_eq_true_eq]
  constructor
  · rintro ⟨h1, h2⟩
    refine ⟨(hpr p le_rfl).1 h1, ?_⟩
    rintro ⟨_, d, hd, h3, ha, hb, hc⟩
    rw [Finset.mem_Icc] at hd
    apply h2 (d - 1) (by omega)
    rw [show d - 1 + 1 = d by omega]
    exact ⟨⟨⟨h3, (hpr _ (by omega)).2 ha⟩, (hpr _ (by omega)).2 hb⟩, (hpr _ (by omega)).2 hc⟩
  · rintro ⟨h1, h2⟩
    refine ⟨(hpr p le_rfl).2 h1, fun i hi hconj => ?_⟩
    obtain ⟨⟨⟨h3, ha⟩, hb⟩, hc⟩ := hconj
    exact h2 ⟨h1, i + 1, Finset.mem_Icc.2 ⟨by omega, by omega⟩, h3, (hpr _ (by omega)).1 ha,
      (hpr _ (by omega)).1 hb, (hpr _ (by omega)).1 hc⟩

end OMA.Oeis216496H1

theorem OMA.solution : OMA.R_oeis_a216496_R1.H1 := by
  have h1 : IsTerm 557 := (OMA.Oeis216496H1.termB_iff 557 (by norm_num)).1 (by decide +kernel)
  have h2 : Nat.count IsTerm 557 = 24 := by
    rw [Nat.count_eq_card_filter_range]
    rw [Finset.filter_congr (q := fun x => OMA.Oeis216496H1.termB x = true)
      (fun x hx => (OMA.Oeis216496H1.termB_iff x
        (by have := Finset.mem_range.1 hx; omega)).symm)]
    decide +kernel
  show Nat.nth IsTerm (25 - 1) = 557
  rw [show 25 - 1 = Nat.count IsTerm 557 from h2.symm]
  exact Nat.nth_count h1
