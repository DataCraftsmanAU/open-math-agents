import OMAReductions.R_Erdos349_erdos_349_variants_floor_3_halves_even_R1

/-!
Erdos 349: the Wagstaff congruence condition implies even floors.

`floor ((3/2 : ℝ)^n)` is the natural quotient `3^n / 2^n`. Under
`3^n % 2^(n+1) < 2^n` that quotient is `2 * (3^n / 2^(n+1))`, hence even, so the
natural numbers with an even floor are unbounded, hence infinite.
-/

-- The floor is the natural quotient; both bounds clear the denominator with `field_simp`.
theorem OMA.floor_three_halves (n : ℕ) : ⌊(3 / 2 : ℝ) ^ n⌋ = (3 ^ n / 2 ^ n : ℕ) := by
  have h2n : (2 : ℝ) ^ n ≠ 0 := pow_ne_zero n (by norm_num : (2 : ℝ) ≠ 0)
  rw [div_pow, Int.floor_eq_iff]
  constructor
  . have h := Nat.div_mul_le_self (3 ^ n) (2 ^ n)
    field_simp [h2n]
    exact_mod_cast h
  . have hmod : 3 ^ n % 2 ^ n < 2 ^ n := Nat.mod_lt _ (Nat.pow_pos (by norm_num : (0 : ℕ) < 2))
    have hdiv : 3 ^ n / 2 ^ n * 2 ^ n + 3 ^ n % 2 ^ n = 3 ^ n :=
      by rw [Nat.mul_comm, Nat.div_add_mod]
    have h4 : (3 ^ n / 2 ^ n + 1) * 2 ^ n = 3 ^ n / 2 ^ n * 2 ^ n + 2 ^ n :=
      by rw [Nat.add_mul, Nat.one_mul]
    have hup : 3 ^ n < 2 ^ n * (3 ^ n / 2 ^ n + 1) := by
      rw [Nat.mul_comm]
      omega
    field_simp [h2n]
    exact_mod_cast hup

-- The hypothesis supplies arbitrarily large n with 3^n = 2^(n+1) * q + r and r < 2^n, and
-- then 3^n / 2^n = 2 * q.
theorem OMA.solution : OMA.R_Erdos349_erdos_349_variants_floor_3_halves_even_R1.H1 := by
  intro h
  refine Set.infinite_of_forall_exists_gt (fun N => ?_)
  obtain ⟨n, hn, hmod⟩ := h (N + 1)
  have hdiv : 3 ^ n = 2 ^ (n + 1) * (3 ^ n / 2 ^ (n + 1)) + 3 ^ n % 2 ^ (n + 1) :=
    (Nat.div_add_mod _ _).symm
  have hp1 : 2 ^ (n + 1) = 2 * 2 ^ n := by rw [Nat.pow_succ]; ring
  have h2 : 3 ^ n = 2 ^ n * (2 * (3 ^ n / 2 ^ (n + 1))) + 3 ^ n % 2 ^ (n + 1) :=
    by rw [← Nat.mul_assoc, Nat.mul_comm (2 ^ n) 2, ← hp1, ← hdiv]
  have hm : 2 ^ n * (2 * (3 ^ n / 2 ^ (n + 1))) = 2 * (3 ^ n / 2 ^ (n + 1)) * 2 ^ n :=
    Nat.mul_comm _ _
  have hd1 : (2 * (3 ^ n / 2 ^ (n + 1)) + 1) * 2 ^ n = 2 * (3 ^ n / 2 ^ (n + 1)) * 2 ^ n + 2 ^ n :=
    by rw [Nat.add_mul, Nat.one_mul]
  have hq : 3 ^ n / 2 ^ n = 2 * (3 ^ n / 2 ^ (n + 1)) := Nat.div_eq_of_lt_le (by omega) (by omega)
  have heven : Even ⌊(3 / 2 : ℝ) ^ n⌋ :=
    by rw [OMA.floor_three_halves, hq]; exact_mod_cast even_two_mul _
  exact ⟨n, heven, by omega⟩
