import FormalConjectures.ErdosProblems.«30»

/-!
# Partial results on Erdos Problem 30

`Erdos30.h N` is the maximum size of a Sidon set in `{1, ..., N}`. The conjecture `erdos_30` asks
for `h N = sqrt N + O_eps(N ^ eps)` for every `eps > 0`. The upper side needs the Erdos-Turan and
Lindstrom saving `h N <= sqrt N + N ^ (1/4) + 1`, which is sorry in the pinned module, and the
lower side needs Singer together with prime gaps smaller than any power.

What closes here is the boundary of the open region: the off-diagonal difference count gives
`h N <= 2 sqrt N`, and that already makes the conjecture true at every exponent at least `1/2`.
The open content of `erdos_30` is exactly the range `eps < 1/2`.
-/

open Filter Finset
open scoped Asymptotics

namespace OMA.Erdos30

/-- The off-diagonal difference count: the square of the maximum size of a Sidon set in
`{1, ..., N}` is at most `4 * N`. -/
theorem card_sq_le_four_n (N : ℕ) : Erdos30.h N ^ 2 ≤ 4 * N := by
  have hne : ((Finset.Icc 1 N).powerset.filter fun B : Finset ℕ => IsSidon (B : Set ℕ)).Nonempty :=
    ⟨∅, by simp [IsSidon]⟩
  obtain ⟨B, hB, hBeq⟩ := Finset.exists_mem_eq_sup
    ((Finset.Icc 1 N).powerset.filter fun B : Finset ℕ => IsSidon (B : Set ℕ))
    hne Finset.card
  have hBmem := Finset.mem_filter.mp hB
  have hsub : B ⊆ Finset.Icc 1 N := Finset.mem_powerset.mp hBmem.1
  have hsid : IsSidon (B : Set ℕ) := hBmem.2
  have hcard : B.offDiag.card ≤ (Finset.Icc (-(N : ℤ)) N).card := by
    refine Finset.card_le_card_of_injOn (fun p => (p.1 : ℤ) - p.2) ?_ ?_
    · rintro ⟨a, b⟩ hab
      rw [Finset.mem_coe, Finset.mem_offDiag] at hab
      have ha' := Finset.mem_Icc.mp (hsub hab.1)
      have hb' := Finset.mem_Icc.mp (hsub hab.2.1)
      simp only [Finset.mem_coe, Finset.mem_Icc]
      omega
    · rintro ⟨a, b⟩ ha ⟨c, d⟩ hc hac
      rw [Finset.mem_coe, Finset.mem_offDiag] at ha hc
      simp only at hac
      have hsum : a + d = c + b := by omega
      rcases hsid a ha.1 c hc.1 d hc.2.1 b ha.2.1 hsum with ⟨h1, h2⟩ | ⟨h1, h2⟩
      · simp [h1, h2]
      · exact absurd h1 ha.2.2
  have hIcc : (Finset.Icc (-(N : ℤ)) N).card = 2 * N + 1 := by
    rw [Int.card_Icc]
    omega
  rw [Finset.offDiag_card, hIcc] at hcard
  have hle : B.card ≤ N := by simpa using Finset.card_le_card hsub
  have heq : Erdos30.h N = B.card := by
    simp only [Erdos30.h, Finset.maxSidonSubsetCard]
    exact hBeq
  rw [heq]
  rcases Nat.eq_zero_or_pos B.card with h0 | hpos
  · simp [h0]
  have hkk : B.card ≤ B.card * B.card := Nat.le_mul_of_pos_left _ hpos
  calc B.card ^ 2 = B.card * B.card := sq B.card
    _ ≤ 2 * N + 1 + B.card := by omega
    _ ≤ 4 * N := by omega

/-- `h N <= 2 * sqrt N` for `N >= 1`: the counting bound in the shape the conjecture wants. -/
theorem h_le_two_sqrt (N : ℕ) : (Erdos30.h N : ℝ) ≤ 2 * Real.sqrt N := by
  have h1 : ((Erdos30.h N : ℝ)) ^ 2 ≤ 4 * N := by exact_mod_cast card_sq_le_four_n N
  have h2 : (2 : ℝ) * Real.sqrt N = Real.sqrt (4 * N) := by
    rw [show (4 : ℝ) * N = (2 : ℝ) ^ 2 * N by ring, Real.sqrt_mul (by positivity),
      Real.sqrt_sq (by norm_num)]
  rw [h2, ← Real.sqrt_sq (by positivity : (0 : ℝ) ≤ (Erdos30.h N : ℝ))]
  exact Real.sqrt_le_sqrt h1

/-- `h` is monotone in `N`. -/
theorem h_mono : Monotone Erdos30.h := by
  intro i j hij
  have hIcc : Finset.Icc 1 i ⊆ Finset.Icc 1 j := Finset.Icc_subset_Icc (by omega) hij
  show ((Finset.Icc 1 i).powerset.filter fun B : Finset ℕ => IsSidon (B : Set ℕ)).sup Finset.card ≤ _
  refine Finset.sup_le_iff.mpr fun B hB => Finset.le_sup ?_
  rw [Finset.mem_filter, Finset.mem_powerset] at hB ⊢
  exact ⟨hB.1.trans hIcc, hB.2⟩

/-- **The boundary of the open region.** For every `eps >= 1/2`,
`h N - sqrt N = O(N ^ eps)`. The conjecture quantifies over every `eps > 0`, so what is open is
exactly the subpolynomial range `eps < 1/2`. -/
theorem target_at (eps : ℝ) (heps : (1 : ℝ) / 2 ≤ eps) :
    (fun N => Erdos30.h N - (N : ℝ).sqrt) =O[atTop] fun N => (N : ℝ) ^ eps := by
  have hpos : 0 < eps := by linarith
  refine Asymptotics.IsBigO.of_bound 2 (eventually_atTop.mpr ⟨1, fun N hN => ?_⟩)
  have hup : (Erdos30.h N : ℝ) ≤ 2 * Real.sqrt N := h_le_two_sqrt N
  have hsqrt : Real.sqrt (N : ℝ) ≤ (N : ℝ) ^ eps := by
    rw [Real.sqrt_eq_rpow]
    exact Real.rpow_le_rpow_of_exponent_le (by exact_mod_cast hN) heps
  have hg : ‖((N : ℝ) ^ eps : ℝ)‖ = (N : ℝ) ^ eps := by
    rw [Real.norm_eq_abs, abs_of_nonneg (by positivity)]
  rw [Real.norm_eq_abs, hg]
  have hlo : (Erdos30.h N : ℝ) - Real.sqrt N ≥ -(2 * (N : ℝ) ^ eps) := by
    have : (0 : ℝ) ≤ Real.sqrt N := Real.sqrt_nonneg _
    have : 0 ≤ (N : ℝ) ^ eps := by positivity
    nlinarith [hsqrt]
  have hhi : (Erdos30.h N : ℝ) - Real.sqrt N ≤ 2 * (N : ℝ) ^ eps := by
    have : 0 ≤ (N : ℝ) ^ eps := by positivity
    nlinarith [hsqrt]
  rw [abs_le]
  exact ⟨hlo, hhi⟩

end OMA.Erdos30
