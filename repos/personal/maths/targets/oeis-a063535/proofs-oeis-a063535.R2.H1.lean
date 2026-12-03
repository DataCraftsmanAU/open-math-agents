import OMAReductions.R_oeis_a063535_R2

-- Step oeis-a063535.R1.H1: the AM-GM inclusion. Writing a = p(k), b = p(k+1),
-- c = p(k+2), the hypothesis is b^2 < a * c and the conclusion is a + c > 2 * b.
-- The proof is (a + c)^2 >= 4 * a * c, which is (a - c)^2 >= 0 in disguise, then the
-- strict transfer b^2 < a * c gives (a + c)^2 > (2 * b)^2, and on naturals the square
-- is monotone, so a + c > 2 * b. No prime theory is needed: only the shape of the triple.

namespace OMA.S_oeis_a063535_R1_H1Proof

lemma amgm (a b c : ℕ) (h : b ^ 2 < a * c) : 2 * b < a + c := by
  have hsq : ((a : ℤ) + c) ^ 2 >= 4 * (a : ℤ) * c := by
    nlinarith [sq_nonneg ((a : ℤ) - c)]
  have hlt : (b : ℤ) ^ 2 < (a : ℤ) * c := by exact_mod_cast h
  have h4 : ((a : ℤ) + c) ^ 2 > (2 * (b : ℤ)) ^ 2 := by nlinarith
  have hkey : (a + c) ^ 2 > (2 * b) ^ 2 := by exact_mod_cast h4
  by_contra hge
  have hle : a + c <= 2 * b := by omega
  have hsq2 : (a + c) * (a + c) <= (2 * b) * (2 * b) := by nlinarith
  have hle2 : (a + c) ^ 2 <= (2 * b) ^ 2 := by
    rw [Nat.pow_two, Nat.pow_two]
    exact hsq2
  omega

end OMA.S_oeis_a063535_R1_H1Proof

theorem OMA.solution : OMA.R_oeis_a063535_R2.H1 := by
  intro q hq
  rcases hq with ⟨ k, rfl, h ⟩
  have hkey := OMA.S_oeis_a063535_R1_H1Proof.amgm (Nat.nth Nat.Prime k)
    (Nat.nth Nat.Prime (k + 1)) (Nat.nth Nat.Prime (k + 2)) h
  refine ⟨ k, rfl, ?_ ⟩
  omega
