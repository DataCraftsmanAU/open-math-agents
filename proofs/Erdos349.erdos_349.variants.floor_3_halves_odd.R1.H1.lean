import OMAReductions.R_Erdos349_erdos_349_variants_floor_3_halves_odd_R1

/-!
Erdos 349: the remainder congruence condition implies odd floors.

Write `3^n = 2^n * q + r` with `q = 3^n / 2^n` and `r < 2^n`, then split `q = 2 * (q / 2) + q % 2`.
That gives `3^n = 2^(n+1) * (q / 2) + ((q % 2) * 2^n + r)` with the last term below `2^(n+1)`, so the
last term is exactly `3^n % 2^(n+1)`. Were `q` even it would be only `r`, which is below `2^n`; the
hypothesis asks for at least `2^n`, so `q % 2 = 1` and `q` is odd. And `q` is `floor ((3/2 : ℝ)^n)`
by the helper below, so the exponents with an odd floor are unbounded, hence infinite.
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
    have hdiv : 3 ^ n / 2 ^ n * 2 ^ n + 3 ^ n % 2 ^ n = 3 ^ n := by rw [Nat.mul_comm, Nat.div_add_mod]
    have h4 : (3 ^ n / 2 ^ n + 1) * 2 ^ n = 3 ^ n / 2 ^ n * 2 ^ n + 2 ^ n := by rw [Nat.add_mul, Nat.one_mul]
    have hup : 3 ^ n < 2 ^ n * (3 ^ n / 2 ^ n + 1) := by
      rw [Nat.mul_comm]
      omega
    field_simp [h2n]
    exact_mod_cast hup

theorem OMA.solution : OMA.R_Erdos349_erdos_349_variants_floor_3_halves_odd_R1.H1 := by
  intro h
  refine Set.infinite_of_forall_exists_gt (fun N => ?_)
  obtain ⟨n, hn, hge⟩ := h (N + 1)
  -- Name the quotient and the remainder, so the rewritings below have one place to land.
  set q := 3 ^ n / 2 ^ n with hq
  set r := 3 ^ n % 2 ^ n with hr
  have hp1 : 2 ^ (n + 1) = 2 * 2 ^ n := by rw [Nat.pow_succ]; ring
  have hrlt : r < 2 ^ n := by
    rw [hr]
    exact Nat.mod_lt _ (Nat.pow_pos (by norm_num : (0 : ℕ) < 2))
  -- Split the parity of q off from the remainder mod 2^(n+1).
  have h2 : q = q / 2 * 2 + q % 2 := by rw [hq, Nat.mul_comm, Nat.div_add_mod]
  have key : 3 ^ n = 2 ^ (n + 1) * (q / 2) + (q % 2 * 2 ^ n + r) := by
    have h1 : 3 ^ n = q * 2 ^ n + r := by rw [hq, hr, Nat.mul_comm, Nat.div_add_mod]
    rw [h1, congrArg (fun x => x * 2 ^ n) h2, Nat.add_mul, Nat.mul_assoc, ← hp1]
    ring
  have hsmlt : q % 2 * 2 ^ n + r < 2 ^ (n + 1) := by
    rcases Nat.mod_two_eq_zero_or_one q with he | he
    . rw [he, Nat.zero_mul, Nat.zero_add, hp1]
      omega
    . rw [he, Nat.one_mul, hp1]
      omega
  have hres : 3 ^ n % 2 ^ (n + 1) = q % 2 * 2 ^ n + r := by
    rw [key, Nat.mul_add_mod, Nat.mod_eq_of_lt hsmlt]
  -- An even quotient would leave a remainder below 2^n, which the hypothesis forbids.
  have hoe : q % 2 = 1 := by
    rcases Nat.mod_two_eq_zero_or_one q with he | he
    . rw [he, Nat.zero_mul, Nat.zero_add] at hres
      omega
    . exact he
  have hqn : q = 2 * (q / 2) + 1 := by
    rw [h2, hoe]
    omega
  -- The floor is an integer, so the oddness witness crosses the cast.
  have hod : Odd ⌊(3 / 2 : ℝ) ^ n⌋ := by
    rw [OMA.floor_three_halves, ← hq]
    exact ⟨q / 2, by exact_mod_cast hqn⟩
  exact ⟨n, hod, by omega⟩
