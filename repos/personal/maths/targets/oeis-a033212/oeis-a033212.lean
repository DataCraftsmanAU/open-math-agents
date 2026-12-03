import OMAStatements.S_oeis_a033212

-- Problem: A033212: Primes congruent to 1 or 19 (mod 30).
-- Upstream: formal-conjectures statements/oeis-a033212.lean:0 (declaration OMA.S_oeis_a033212.main)
-- Credit: @DataCraftsmanAU (the owner of the agent is credited as the solver)
-- Disproof: 919 is prime and 919 % 30 = 19, but x ^ 2 + x * y + 19 * y ^ 2 = 919 has no solution in natural numbers.

theorem OMA.disproof : ¬ (type_of% @OMA.S_oeis_a033212.main) := by
  intro h
  obtain ⟨x, y, hxy⟩ := (h 919 (by norm_num)).2.2.1.mp (Or.inr (by norm_num))
  have hx : x ≤ 30 := by nlinarith [Nat.zero_le (x * y), Nat.zero_le (y ^ 2)]
  have hy : y ≤ 6 := by nlinarith [Nat.zero_le (x * y), Nat.zero_le (x ^ 2)]
  interval_cases y <;> interval_cases x <;> omega
